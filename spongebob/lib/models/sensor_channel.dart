enum ChannelStatus { locked, settling, queued }

extension ChannelStatusLabel on ChannelStatus {
  String get label => switch (this) {
        ChannelStatus.locked => 'locked',
        ChannelStatus.settling => 'settling',
        ChannelStatus.queued => 'queued',
      };
}

/// One probe channel streaming during a live read.
class SensorChannel {
  const SensorChannel({
    required this.name,
    required this.unit,
    required this.status,
    required this.value,
    required this.progress,
  });

  final String name;
  final String unit;
  final ChannelStatus status;

  /// Null while the channel is still queued.
  final String? value;

  /// 0..1 confidence fill shown under the value.
  final double progress;
}
