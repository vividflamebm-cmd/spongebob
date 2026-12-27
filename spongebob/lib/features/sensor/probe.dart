import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:universal_ble/universal_ble.dart';

typedef Probe = ({String id, String name, int? rssi});
typedef Sample = Map<String, num>;

/// Nordic UART messages can span several BLE notifications.
class SampleDecoder {
  SampleDecoder(this.request);
  final String request;
  final _buffer = <int>[];
  static const labels = {
    'hardness': 'Hardness (ppm)',
    'chlorine': 'Chlorine (mg/L)',
    'ph': 'pH',
    'tds': 'Dissolved solids (ppm)',
    'score': 'Score',
    'temperature': 'Temperature (°C)',
    'conductivity': 'Conductivity (µS/cm)',
  };
  static const requiredMetrics = ['hardness', 'chlorine', 'ph', 'tds'];
  Sample? add(List<int> bytes) {
    for (final byte in bytes) {
      if (byte != 10) {
        if (_buffer.length >= 2048) {
          _buffer.clear();
          throw const FormatException('Message too long');
        }
        _buffer.add(byte);
        continue;
      }
      final line = utf8.decode(_buffer).trim();
      _buffer.clear();
      if (line.isEmpty) continue;
      final data = jsonDecode(line);
      if (data is! Map<String, dynamic> || data['id'] != request) continue;
      if (data['error'] != null) {
        throw const ProbeError(
          'The probe could not take a reading. Check the sensors and retry.',
        );
      }
      final result = <String, num>{};
      for (final key in labels.keys) {
        final value = data[key];
        if (value == null) continue;
        final max = switch (key) {
          'ph' => 14,
          'score' => 100,
          'temperature' => 150,
          _ => 1000000,
        };
        if (value is! num ||
            !value.isFinite ||
            value < (key == 'temperature' ? -50 : 0) ||
            value > max ||
            (key == 'score' && value is! int)) {
          throw FormatException('Invalid $key');
        }
        result[key] = value;
      }
      if (result.isEmpty) {
        throw const FormatException('No supported measurements');
      }
      return result;
    }
    return null;
  }
}

class ProbeError implements Exception {
  const ProbeError(this.message);
  final String message;
}

abstract interface class ProbeLink {
  Future<void> scan(void Function(Probe) found);
  Future<void> stop();
  Future<void> connect(Probe device, void Function() disconnected);
  Future<Sample> read();
  Future<void> close();
}

class UartProbe implements ProbeLink {
  static const service = '6e400001-b5a3-f393-e0a9-e50e24dcca9e';
  static const rx = '6e400002-b5a3-f393-e0a9-e50e24dcca9e';
  static const tx = '6e400003-b5a3-f393-e0a9-e50e24dcca9e';
  static const timeout = Duration(seconds: 12);
  StreamSubscription<BleDevice>? _scan;
  StreamSubscription<bool>? _connection;
  StreamSubscription<Uint8List>? _notifications;
  String? _id;
  bool _closed = false, _noResponse = false;
  Completer<Sample>? _pending;
  SampleDecoder? _decoder;
  @override
  Future<void> scan(void Function(Probe) found) async {
    const permission = ProbeError(
      'Allow Bluetooth or Nearby Devices in Settings. Older Android phones also need location access.',
    );
    try {
      await UniversalBle.requestPermissions();
    } catch (_) {
      throw permission;
    }
    if (_closed) return;
    final state = await UniversalBle.getBluetoothAvailabilityState();
    if (state == AvailabilityState.unauthorized) throw permission;
    if (state == AvailabilityState.unsupported) {
      throw const ProbeError(
        'Bluetooth LE is unavailable on this device. Try a physical phone.',
      );
    }
    if (state != AvailabilityState.poweredOn) {
      throw const ProbeError('Turn on Bluetooth, then scan again.');
    }
    if (_closed) return;
    _scan = UniversalBle.scanStream.listen(
      (d) => found((
        id: d.deviceId,
        name: d.name?.trim().isNotEmpty == true ? d.name! : 'UART probe',
        rssi: d.rssi,
      )),
    );
    await UniversalBle.startScan(
      scanFilter: ScanFilter(withServices: [service]),
    );
    if (_closed) await UniversalBle.stopScan();
  }

  @override
  Future<void> stop() async {
    final sub = _scan;
    _scan = null;
    if (sub == null) return;
    await sub.cancel();
    await UniversalBle.stopScan();
  }

  @override
  Future<void> connect(Probe device, void Function() disconnected) async {
    await stop();
    if (_closed) return;
    final id = _id = device.id;
    await UniversalBle.connect(id, timeout: timeout);
    if (_closed) {
      await UniversalBle.disconnect(id, timeout: timeout);
      return;
    }
    _connection = UniversalBle.connectionStream(id).listen((connected) {
      if (!connected && !_closed) {
        _fail();
        disconnected();
      }
    });
    final services = await UniversalBle.discoverServices(id, timeout: timeout);
    if (_closed) return;
    final chars = services
        .where((s) => s.uuid.toLowerCase() == service)
        .expand((s) => s.characteristics);
    final write = chars.where((c) => c.uuid.toLowerCase() == rx).firstOrNull;
    final notify = chars.where((c) => c.uuid.toLowerCase() == tx).firstOrNull;
    if (write == null ||
        notify == null ||
        !notify.properties.contains(CharacteristicProperty.notify) ||
        !write.properties.any(
          (p) =>
              p == CharacteristicProperty.write ||
              p == CharacteristicProperty.writeWithoutResponse,
        )) {
      throw const ProbeError(
        'This device does not support TapLine’s UART connection.',
      );
    }
    _noResponse = !write.properties.contains(CharacteristicProperty.write);
    _notifications = UniversalBle.characteristicValueStream(id, tx).listen((
      bytes,
    ) {
      final pending = _pending;
      if (pending == null || pending.isCompleted) return;
      try {
        final sample = _decoder!.add(bytes);
        if (sample != null) pending.complete(sample);
      } catch (e) {
        pending.completeError(e);
      }
    }, onError: (_) => _fail());
    await UniversalBle.subscribeNotifications(
      id,
      service,
      tx,
      timeout: timeout,
    );
  }

  void _fail() {
    final pending = _pending;
    if (pending != null && !pending.isCompleted) {
      pending.completeError(
        const ProbeError('Probe disconnected. Connect again.'),
      );
    }
  }

  @override
  Future<Sample> read() async {
    final id = _id;
    if (id == null || _closed || _pending != null) {
      throw const ProbeError('Reconnect the probe and try again.');
    }
    final request = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    _decoder = SampleDecoder(request);
    final pending = _pending = Completer<Sample>();
    try {
      final result = await Future.wait<Object?>([
        pending.future,
        UniversalBle.write(
          id,
          service,
          rx,
          Uint8List.fromList(ascii.encode('READ $request\n')),
          withoutResponse: _noResponse,
          timeout: timeout,
        ).then<Object?>((_) => null),
      ], eagerError: true).timeout(const Duration(seconds: 45));
      return result.first as Sample;
    } finally {
      _pending = null;
      _decoder = null;
    }
  }

  @override
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    _fail();
    await _connection?.cancel();
    await _notifications?.cancel();
    try {
      await stop();
    } catch (_) {}
    final id = _id;
    if (id != null) {
      try {
        await UniversalBle.disconnect(id, timeout: timeout);
      } catch (_) {}
    }
  }
}
