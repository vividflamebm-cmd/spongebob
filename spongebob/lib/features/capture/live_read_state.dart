import 'package:spongebob/data/demo_readings.dart';
import 'package:spongebob/models/sensor_channel.dart';

/// Derives everything the live read screen shows from a single elapsed count,
/// so the screen stays presentational and the sampling behaviour is testable.
class LiveReadState {
  const LiveReadState._({
    required this.elapsed,
    required this.channels,
    required this.windowSeconds,
    required this.temperatureC,
    required this.driftC,
    required this.depthMm,
  });

  /// Seconds since the probe was dipped.
  final int elapsed;
  final List<SensorChannel> channels;

  /// Position inside the rolling sample window.
  final int windowSeconds;

  final double temperatureC;
  final double driftC;
  final int depthMm;

  /// A read runs for 45 s; the concept captures it at 23 s.
  static const totalSeconds = 45;

  /// The probe settles for the first 9 s, then the sample window rolls.
  static const settleSeconds = 9;

  factory LiveReadState.at(int elapsed) {
    final sampling = (elapsed - settleSeconds).clamp(0, totalSeconds);
    return LiveReadState._(
      elapsed: elapsed,
      windowSeconds: sampling % DemoReadings.sampleWindowSeconds,
      channels: _channelsAt(elapsed),
      temperatureC: DemoReadings.probeTemperatureC,
      driftC: DemoReadings.probeDriftC,
      depthMm: DemoReadings.probeDepthMm,
    );
  }

  int get lockedCount =>
      channels.where((c) => c.status == ChannelStatus.locked).length;

  int get secondsLeft => (totalSeconds - elapsed).clamp(0, totalSeconds);

  bool get isComplete => elapsed >= totalSeconds;

  double get windowProgress =>
      windowSeconds / DemoReadings.sampleWindowSeconds;

  String get timerLabel {
    final minutes = (elapsed ~/ 60).toString().padLeft(2, '0');
    final seconds = (elapsed % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  static List<SensorChannel> _channelsAt(int elapsed) {
    // Conductivity and temperature lock almost immediately.
    final hardnessProgress = ((elapsed - 12) / 18).clamp(0.0, 1.0);
    final hardnessLocked = elapsed >= 30;
    final hardnessValue = (108 + 10 * hardnessProgress).round();

    final tdsStarted = elapsed >= 30;
    final tdsProgress = ((elapsed - 30) / 12).clamp(0.0, 1.0);
    final tdsLocked = elapsed >= 42;
    final tdsValue = (196 + 18 * tdsProgress).round();

    return [
      const SensorChannel(
        name: 'Conductivity',
        unit: 'µS/cm',
        status: ChannelStatus.locked,
        value: '428',
        progress: 1,
      ),
      const SensorChannel(
        name: 'Temperature',
        unit: '°C',
        status: ChannelStatus.locked,
        value: '14.6',
        progress: 1,
      ),
      SensorChannel(
        name: 'Hardness',
        unit: 'ppm',
        status: hardnessLocked ? ChannelStatus.locked : ChannelStatus.settling,
        value: '$hardnessValue',
        progress: hardnessLocked ? 1 : hardnessProgress,
      ),
      SensorChannel(
        name: 'TDS',
        unit: 'ppm',
        status: tdsLocked
            ? ChannelStatus.locked
            : tdsStarted
                ? ChannelStatus.settling
                : ChannelStatus.queued,
        value: tdsStarted ? '$tdsValue' : null,
        progress: tdsStarted ? tdsProgress : 0,
      ),
    ];
  }
}
