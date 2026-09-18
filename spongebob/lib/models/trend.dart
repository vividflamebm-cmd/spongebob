/// One day on the trends chart: how many reads were taken and how hard the
/// water was on average.
class TrendPoint {
  const TrendPoint({
    required this.dayLabel,
    required this.reads,
    required this.hardnessPpm,
  });

  final String dayLabel;
  final int reads;
  final int hardnessPpm;
}

/// A manual household water-meter entry.
class MeterEntry {
  const MeterEntry({
    required this.label,
    required this.value,
    required this.unit,
    required this.sub,
    required this.fill,
  });

  final String label;
  final String value;
  final String unit;
  final String sub;

  /// 0..1 width of the row bar; 0 hides the bar (summary rows).
  final double fill;
}
