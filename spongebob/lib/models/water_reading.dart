import 'analyte.dart';

enum HardnessBand { soft, moderate, hard, veryHard }

extension HardnessBandLabel on HardnessBand {
  String get label => switch (this) {
        HardnessBand.soft => 'Soft',
        HardnessBand.moderate => 'Moderately hard',
        HardnessBand.hard => 'Hard',
        HardnessBand.veryHard => 'Very hard',
      };

  String get shortLabel => switch (this) {
        HardnessBand.soft => 'Soft',
        HardnessBand.moderate => 'Mod',
        HardnessBand.hard => 'Hard',
        HardnessBand.veryHard => 'Very hard',
      };
}

/// One complete measurement taken at a tap.
class WaterReading {
  const WaterReading({
    required this.number,
    required this.tap,
    required this.takenAtLabel,
    required this.dayLabel,
    required this.minutesAgo,
    required this.durationSeconds,
    required this.grade,
    required this.gradeDelta,
    required this.hardnessPpm,
    required this.hardnessDeltaPpm,
    required this.band,
    required this.chlorineMgL,
    required this.ph,
    required this.tdsPpm,
    required this.tdsDelta,
    required this.channelCount,
    required this.safeToDrink,
    required this.hoursSinceLastRead,
    required this.zoneDeltaPpm,
    required this.zoneName,
    required this.zoneHomes,
    required this.analytes,
  });

  final int number;
  final String tap;
  final String takenAtLabel;
  final String dayLabel;
  final int minutesAgo;
  final int durationSeconds;

  final int grade;
  final int gradeDelta;
  final int hardnessPpm;
  final int hardnessDeltaPpm;
  final HardnessBand band;

  final double chlorineMgL;
  final double ph;
  final int tdsPpm;
  final int tdsDelta;

  final int channelCount;
  final bool safeToDrink;

  final int hoursSinceLastRead;
  final int zoneDeltaPpm;
  final String zoneName;
  final int zoneHomes;

  final List<Analyte> analytes;

  String get readLabel => 'Read $number';
  String get hardnessLabel => '$hardnessPpm ppm CaCO₃';
}
