enum SetupStepState { done, active, locked }

/// A row on the pairing checklist.
class SetupStep {
  const SetupStep({
    required this.title,
    required this.detail,
    required this.state,
    this.progress,
  });

  final String title;
  final String detail;
  final SetupStepState state;

  /// 0..1 fill shown under the active step only.
  final double? progress;
}
