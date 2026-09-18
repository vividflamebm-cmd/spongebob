import 'package:flutter/material.dart';

import 'package:spongebob/models/routine.dart';

abstract final class DemoPlan {
  static const highlight = RoutineHighlight(
    area: RoutineArea.bath,
    badge: 'Hard water routine',
    recipe: '8 min · 38°C · half dose · clarify Fri',
    savingLabel: '-19%',
    savingCaption: 'Soap',
  );

  static const settings = [
    RoutineSetting(
      name: 'Shower',
      detail: '8 min · 38°C · softener bypass',
      icon: Icons.shower_outlined,
      area: RoutineArea.bath,
      status: RoutineStatus.applied,
      statusLabel: 'Applied',
      steps: 12,
      filledSteps: 8,
      leftLabel: '0 min',
      centerLabel: '8 of 12 min budget',
      rightLabel: '12',
    ),
    RoutineSetting(
      name: 'Shampoo',
      detail: '4 mL · lather 1x · match 94',
      icon: Icons.water_drop_outlined,
      area: RoutineArea.bath,
      status: RoutineStatus.applied,
      statusLabel: 'Applied',
      steps: 8,
      filledSteps: 4,
      leftLabel: 'half dose',
      centerLabel: '4 of 8 mL',
      rightLabel: 'full',
    ),
    RoutineSetting(
      name: 'Dishwasher',
      detail: 'Salt level 4 · rinse aid 3 · 55°C',
      icon: Icons.local_drink_outlined,
      area: RoutineArea.kitchen,
      status: RoutineStatus.needsAction,
      statusLabel: 'Raise salt',
      steps: 6,
      filledSteps: 4,
      leftLabel: '1',
      centerLabel: '4 of 6 · was 3',
      rightLabel: '6',
    ),
    RoutineSetting(
      name: 'Kettle descale',
      detail: 'Every 3 weeks · citric 20 g',
      icon: Icons.coffee_outlined,
      area: RoutineArea.kitchen,
      status: RoutineStatus.needsAction,
      statusLabel: 'Due Sat',
      steps: 3,
      filledSteps: 3,
      leftLabel: 'fresh',
      centerLabel: '3 of 3 weeks',
      rightLabel: 'due',
    ),
    RoutineSetting(
      name: 'Laundry',
      detail: '40°C · dose 2 · no softener',
      icon: Icons.local_laundry_service_outlined,
      area: RoutineArea.laundry,
      status: RoutineStatus.applied,
      statusLabel: 'Applied',
      steps: 5,
      filledSteps: 2,
      leftLabel: 'light',
      centerLabel: 'dose 2 of 5',
      rightLabel: 'heavy',
    ),
    RoutineSetting(
      name: 'Garden',
      detail: 'Water 06:30 · rain barrel first',
      icon: Icons.local_florist_outlined,
      area: RoutineArea.garden,
      status: RoutineStatus.applied,
      statusLabel: 'Applied',
      steps: 7,
      filledSteps: 5,
      leftLabel: 'dry',
      centerLabel: '5 of 7 days',
      rightLabel: 'wet',
    ),
  ];

  /// The single "best window now" card on the home screen.
  static const bestWindowTitle = 'Shower';
  static const bestWindowStats = [
    ('Length', '8 min'),
    ('Temp', '38°C'),
    ('Softener', 'Bypass'),
  ];
  static const callsToday = 4;
}
