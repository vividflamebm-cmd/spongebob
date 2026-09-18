import 'package:flutter/widgets.dart';

enum RoutineArea { bath, kitchen, laundry, garden }

extension RoutineAreaLabel on RoutineArea {
  String get label => switch (this) {
        RoutineArea.bath => 'Bath',
        RoutineArea.kitchen => 'Kitchen',
        RoutineArea.laundry => 'Laundry',
        RoutineArea.garden => 'Garden',
      };
}

enum RoutineStatus { applied, needsAction }

/// The headline routine card at the top of the plan.
class RoutineHighlight {
  const RoutineHighlight({
    required this.area,
    required this.badge,
    required this.recipe,
    required this.savingLabel,
    required this.savingCaption,
  });

  final RoutineArea area;
  final String badge;
  final String recipe;
  final String savingLabel;
  final String savingCaption;
}

/// One tunable appliance or habit inside today's plan.
class RoutineSetting {
  const RoutineSetting({
    required this.name,
    required this.detail,
    required this.icon,
    required this.area,
    required this.status,
    required this.statusLabel,
    required this.steps,
    required this.filledSteps,
    required this.leftLabel,
    required this.centerLabel,
    required this.rightLabel,
  });

  final String name;
  final String detail;
  final IconData icon;
  final RoutineArea area;
  final RoutineStatus status;
  final String statusLabel;
  final int steps;
  final int filledSteps;
  final String leftLabel;
  final String centerLabel;
  final String rightLabel;
}
