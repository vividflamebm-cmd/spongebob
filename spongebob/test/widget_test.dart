import "package:flutter/material.dart";
import 'package:flutter_test/flutter_test.dart';

import 'package:spongebob/app.dart';
import 'package:spongebob/features/plan/plan_screen.dart';
import 'package:spongebob/features/shelf/shelf_screen.dart';

void main() {
  testWidgets('home shows the latest grade and hardness', (tester) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const TaplineApp());

    expect(find.text("My water"), findsOneWidget);
    expect(find.text('74'), findsOneWidget);
    expect(find.text('118 ppm', findRichText: true), findsOneWidget);
  });

  testWidgets('bottom bar moves between the plan and shelf tabs', (
    tester,
  ) async {
    await tester.pumpWidget(const TaplineApp());

    await tester.tap(find.text('Plan').last);
    await tester.pumpAndSettle();
    expect(find.byType(PlanScreen), findsOneWidget);

    await tester.tap(find.text('Shelf').last);
    await tester.pumpAndSettle();
    expect(find.byType(ShelfScreen), findsOneWidget);
  });

  testWidgets('plan filter chips narrow the settings list', (tester) async {
    await tester.pumpWidget(const TaplineApp());

    await tester.tap(find.text('Plan').last);
    await tester.pumpAndSettle();
    expect(find.text('Shower'), findsOneWidget);

    // The chip is the first 'Laundry' in the tree; the card title follows it.
    await tester.tap(find.text('Laundry').first);
    await tester.pumpAndSettle();
    expect(find.text('Shower'), findsNothing);
    expect(
      find.text('40\u00b0C \u00b7 dose 2 \u00b7 no softener'),
      findsOneWidget,
    );
  });

  testWidgets('profile returns to the selected tab', (tester) async {
    await tester.pumpWidget(const TaplineApp());
    for (final tab in ['Home', 'Plan', 'Trends', 'Shelf']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('G'));
      await tester.pumpAndSettle();
      expect(find.text('Guest'), findsOneWidget);
      await tester.tap(find.byTooltip('Close profile'));
      await tester.pumpAndSettle();
      expect(
        find.text(tab == 'Home' ? 'My water' : tab),
        tab == 'Home' ? findsOneWidget : findsNWidgets(2),
      );
    }
  });

  testWidgets('dial and live reading both open full results', (tester) async {
    await tester.pumpWidget(const TaplineApp());
    await tester.tap(find.text('74'));
    await tester.pumpAndSettle();
    expect(find.text('118 ppm CaCO₃'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New reading'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('SAMPLING'), findsOneWidget);
    await tester.pump(const Duration(seconds: 23));
    await tester.pumpAndSettle();
    expect(find.text('118 ppm CaCO₃'), findsOneWidget);
  });
}
