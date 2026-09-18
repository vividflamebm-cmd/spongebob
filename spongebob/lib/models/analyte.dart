/// A single measured constituent shown on the read result breakdown.
class Analyte {
  const Analyte({
    required this.name,
    required this.value,
    required this.unit,
    required this.scaleMax,
    required this.targetLow,
    required this.targetHigh,
    required this.targetLabel,
  });

  final String name;
  final double value;
  final String unit;
  final double scaleMax;
  final double targetLow;
  final double targetHigh;
  final String targetLabel;

  bool get inRange => value >= targetLow && value <= targetHigh;

  /// 0..1 position of the reading along the full scale.
  double get position => (value / scaleMax).clamp(0.0, 1.0);

  double get targetStart => (targetLow / scaleMax).clamp(0.0, 1.0);
  double get targetEnd => (targetHigh / scaleMax).clamp(0.0, 1.0);

  String get valueLabel {
    final fixed = value.toStringAsFixed(2);
    if (value >= 10) return value.toStringAsFixed(0);
    return fixed.endsWith('0') ? value.toStringAsFixed(1) : fixed;
  }
}
