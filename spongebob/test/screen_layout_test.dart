import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:spongebob/core/theme/app_theme.dart';
import 'package:spongebob/data/demo_readings.dart';
import 'package:spongebob/features/capture/live_read_screen.dart';
import 'package:spongebob/features/household/household_screen.dart';
import 'package:spongebob/features/plan/plan_screen.dart';
import 'package:spongebob/features/result/read_result_screen.dart';
import 'package:spongebob/features/setup/pair_sensor_screen.dart';
import 'package:spongebob/features/shelf/shelf_screen.dart';
import 'package:spongebob/features/trends/trends_screen.dart';
import 'package:spongebob/navigation/root_shell.dart';

/// Every screen is laid out at phone size and scrolled to the end. A RenderFlex
/// overflow or a failed assertion shows up here as a thrown exception.
void main() {
  const screens = <String, Widget>{
    'root shell': RootShell(),
    'plan': PlanScreen(onOpenShelf: _noop),
    'shelf': ShelfScreen(),
    'trends': TrendsScreen(),
    'household': HouseholdScreen(),
    'live read': LiveReadScreen(),
    'read result': ReadResultScreen(reading: DemoReadings.latest),
    'pair sensor': PairSensorScreen(),
  };

  for (final entry in screens.entries) {
    testWidgets('${entry.key} lays out on a phone', (tester) async {
      tester.view
        ..physicalSize = const Size(1206, 2622)
        ..devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(theme: AppTheme.light, home: entry.value),
      );
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);

      final scrollable = find.byType(Scrollable);
      if (scrollable.evaluate().isNotEmpty) {
        await tester.drag(scrollable.first, const Offset(0, -1400));
        await tester.pump();
        expect(tester.takeException(), isNull);
      }
    });
  }
}

void _noop() {}
