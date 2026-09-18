import 'package:flutter_test/flutter_test.dart';

import 'package:spongebob/app.dart';
import 'package:spongebob/features/plan/plan_screen.dart';
import 'package:spongebob/features/shelf/shelf_screen.dart';

void main() {
  testWidgets('home shows the latest grade and hardness', (tester) async {
    await tester.pumpWidget(const TaplineApp());

    expect(find.text("Today's water"), findsOneWidget);
    expect(find.text('74'), findsOneWidget);
    expect(find.text('118 ppm CaCO₃'), findsOneWidget);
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
}
