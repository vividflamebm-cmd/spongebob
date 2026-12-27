import 'dart:async';

import 'package:flutter/material.dart';
import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/features/sensor/probe.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/gradient_button.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';
import 'package:spongebob/shared/widgets/section_header.dart';

class SensorButton extends StatelessWidget {
  const SensorButton({super.key, this.onImport});
  final ValueChanged<Sample>? onImport;
  @override
  Widget build(BuildContext context) => Center(
    child: TextButton.icon(
      icon: const Icon(Icons.bluetooth_searching_rounded),
      label: const Text('Bluetooth probe'),
      onPressed: () async {
        final result = await Navigator.push<Sample>(
          context,
          MaterialPageRoute(
            builder: (_) => SensorScreen(canImport: onImport != null),
          ),
        );
        if (context.mounted && result != null) onImport?.call(result);
      },
    ),
  );
}

enum _Stage {
  intro,
  searching,
  found,
  connecting,
  ready,
  reading,
  result,
  failed,
}

class SensorScreen extends StatefulWidget {
  const SensorScreen({
    super.key,
    required this.canImport,
    this.create = UartProbe.new,
  });
  final bool canImport;
  final ProbeLink Function() create;
  @override
  State<SensorScreen> createState() => _SensorScreenState();
}

class _SensorScreenState extends State<SensorScreen> {
  _Stage stage = _Stage.intro;
  ProbeLink? link;
  Timer? timer;
  final devices = <String, Probe>{};
  Probe? selected;
  Sample? sample;
  String? message;
  bool active(ProbeLink current) => mounted && current == link;

  @override
  void dispose() {
    timer?.cancel();
    unawaited(link?.close());
    super.dispose();
  }

  Future<void> disconnect([String? error]) async {
    timer?.cancel();
    final old = link;
    link = null;
    setState(() {
      devices.clear();
      selected = null;
      sample = null;
      message = error;
      stage = error == null ? _Stage.intro : _Stage.failed;
    });
    await old?.close();
  }

  Future<void> scan() async {
    final current = link = widget.create();
    setState(() {
      stage = _Stage.searching;
      message = null;
      devices.clear();
    });
    try {
      await current.scan((d) {
        if (active(current) && stage == _Stage.searching) {
          setState(() => devices[d.id] = d);
        }
      });
      if (!active(current) || stage != _Stage.searching) return;
      timer = Timer(const Duration(seconds: 12), () async {
        if (!active(current)) return;
        try {
          await current.stop();
        } catch (_) {}
        if (!active(current) || stage != _Stage.searching) return;
        if (devices.isEmpty) {
          await disconnect(
            'No probe found. Keep the probe nearby and make sure it advertises the UART service.',
          );
        } else {
          setState(() => stage = _Stage.found);
        }
      });
    } catch (e) {
      if (active(current)) {
        await disconnect(
          e is ProbeError ? e.message : 'Could not scan. Check Bluetooth permissions and restart the app.',
        );
      }
    }
  }

  Future<void> connect(Probe d) async {
    final current = link!;
    timer?.cancel();
    setState(() {
      selected = d;
      stage = _Stage.connecting;
    });
    try {
      await current.connect(d, () {
        if (active(current)) {
          unawaited(disconnect('Connection lost. Move closer and try again.'));
        }
      });
      if (active(current)) setState(() => stage = _Stage.ready);
    } catch (e) {
      if (active(current)) {
        await disconnect(
          e is ProbeError
              ? e.message
              : 'Unable to connect. Check the probe and scan again.',
        );
      }
    }
  }

  Future<void> read() async {
    final current = link!;
    setState(() {
      stage = _Stage.reading;
      message = null;
      sample = null;
    });
    try {
      final result = await current.read();
      if (active(current)) {
        setState(() {
          sample = result;
          stage = _Stage.result;
        });
      }
    } catch (e) {
      if (active(current)) {
        setState(() {
          stage = _Stage.ready;
          message = switch (e) {
            TimeoutException() =>
              'No response in 45 seconds. Retry or reconnect.',
            FormatException() =>
              'The probe sent an invalid sample. Please try again.',
            ProbeError() => e.message,
            _ => 'Could not read from the probe. Try reconnecting.',
          };
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final busy = [
      _Stage.searching,
      _Stage.connecting,
      _Stage.reading,
    ].contains(stage);
    final connected = [
      _Stage.ready,
      _Stage.result,
      _Stage.reading,
    ].contains(stage);
    final title = switch (stage) {
      _Stage.intro => 'Connect a probe',
      _Stage.searching => 'Searching…',
      _Stage.found => 'Select a probe',
      _Stage.connecting => 'Connecting…',
      _Stage.ready => 'Probe ready',
      _Stage.reading => 'Measuring…',
      _Stage.result => 'Review reading',
      _Stage.failed => 'Try again',
    };
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('Bluetooth probe', style: AppText.cardTitle),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 36),
          children: [
            Center(
              child: Container(
                width: 118,
                height: 118,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface,
                  boxShadow: AppColors.cardShadow,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (busy)
                      const SizedBox.square(
                        dimension: 100,
                        child: CircularProgressIndicator(strokeWidth: 5),
                      ),
                    Icon(
                      connected
                          ? Icons.bluetooth_connected_rounded
                          : Icons.bluetooth_searching_rounded,
                      size: 52,
                      color: AppColors.violetDeep,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(title, style: AppText.display, textAlign: TextAlign.center),
            const SizedBox(height: 10),
            Text(
              selected?.name ??
                  'Turn on your ESP32 probe and keep it near your phone.',
              style: AppText.body,
              textAlign: TextAlign.center,
            ),
            if (message != null)
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: AppText.body.copyWith(color: AppColors.danger),
                ),
              ),
            const SizedBox(height: 24),
            if (stage == _Stage.intro || stage == _Stage.failed) ...[
              const AppCard(
                child: Text(
                  'Choose only your own probe. TapLine looks for Bluetooth LE devices advertising Nordic UART.',
                  style: AppText.body,
                ),
              ),
              const SizedBox(height: 20),
              GradientButton(label: 'Scan for probes', onPressed: scan),
            ],
            if (stage == _Stage.searching || stage == _Stage.found) ...[
              const SectionHeader(label: 'Nearby probes'),
              for (final d in devices.values)
                Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: AppCard(
                    padding: EdgeInsets.zero,
                    child: IconListRow(
                      title: d.name,
                      subtitle:
                          '${d.id.length > 8 ? d.id.substring(d.id.length - 8) : d.id}${d.rssi == null ? "" : " · ${d.rssi} dBm"}',
                      icon: Icons.sensors_rounded,
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => connect(d),
                    ),
                  ),
                ),
            ],
            if (stage == _Stage.ready) ...[
              const AppCard(
                child: Text(
                  'Place the probe in the water sample. Keep it still until the measurement arrives.',
                  style: AppText.body,
                ),
              ),
              const SizedBox(height: 22),
              GradientButton(label: 'Take reading', onPressed: read),
            ],
            if (stage == _Stage.reading)
              const Text(
                'Waiting for measurements from your probe.',
                textAlign: TextAlign.center,
                style: AppText.body,
              ),
            if (sample case final values?) ...[
              AppCard(
                child: Column(
                  children: [
                    for (final e in values.entries)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                SampleDecoder.labels[e.key]!,
                                style: AppText.body,
                              ),
                            ),
                            Flexible(
                              child: Text('${e.value}', style: AppText.title),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              if (widget.canImport &&
                  values.keys.any(SampleDecoder.requiredMetrics.contains)) ...[
                const Text(
                  'Choose a tap and check the measurements before saving. Temperature and conductivity are preview only.',
                  style: AppText.body,
                ),
                const SizedBox(height: 14),
                GradientButton(
                  label: 'Review and save',
                  onPressed: () => Navigator.pop(context, values),
                ),
              ] else
                Text(
                  widget.canImport
                      ? 'No supported water measurements to save.'
                      : 'Guest preview · Sign in before taking a reading to save it.',
                  style: AppText.body,
                ),
              TextButton(
                onPressed: read,
                child: const Text('Take another reading'),
              ),
            ],
            if (link != null)
              TextButton(
                onPressed: disconnect,
                child: Text(connected ? 'Disconnect' : 'Cancel'),
              ),
          ],
        ),
      ),
    );
  }
}
