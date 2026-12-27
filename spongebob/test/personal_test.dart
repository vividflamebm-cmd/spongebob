import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spongebob/app.dart';
import 'package:spongebob/features/account/account.dart';

import 'account_test.dart' show TestAccounts;

void main() {
  testWidgets(
    'household, preferences, readings and products stay with the signed-in UID',
    (tester) async {
      tester.view
        ..physicalSize = const Size(375, 850)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final auth = TestAccounts();
      addTearDown(auth.events.close);
      await tester.pumpWidget(TaplineApp(accounts: auth));
      Future<void> change(Account? user) async {
        auth.events.add(user);
        await tester.pumpAndSettle();
      }

      Future<void> tap(Finder f) async {
        await tester.ensureVisible(f);
        await tester.tap(f);
        await tester.pumpAndSettle();
      }

      Future<void> label(String text) => tap(find.text(text).last);
      Future<void> fill(List<String> values) async {
        for (final (i, v) in values.indexed) {
          await tester.enterText(find.byType(TextFormField).at(i), v);
        }
        await label('Save');
      }

      const a = Account('a', 'alice@example.org');
      await change(a);
      expect(find.text('Your first reading'), findsOneWidget);
      await label('AL');
      await label('Edit');
      await fill(['Hill House', 'Alice, Jo', 'Sink, Garden']);
      expect(find.text('Hill House'), findsOneWidget);
      await tap(find.byType(Switch).first);
      expect(auth.store('a').data['alerts'], isTrue);
      await label('Shelf');
      await tap(find.byTooltip('Save Chelating shampoo'));
      expect(find.text('Saved · 1'), findsOneWidget);
      await label('Home');
      await label('New reading');
      await fill(['Sink', '98', '0.32', '15', '220', '81']);
      expect(find.textContaining('from 0 to 14'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).at(3), '7.3');
      await label('Save');
      expect(find.text('81'), findsOneWidget);
      await label('Trends');
      expect(find.text('Sink'), findsOneWidget);
      await change(const Account('b', 'bob@example.org'));
      expect(find.text('Sink'), findsNothing);
      expect(find.text('HILL HOUSE'), findsNothing);
      await label('Shelf');
      expect(find.text('Saved · 0'), findsOneWidget);
      await change(a);
      expect(find.text('Saved · 1'), findsOneWidget);
      await tap(find.byTooltip('Remove Chelating shampoo'));
      expect(find.text('Saved · 0'), findsOneWidget);
      await label('Home');
      expect(find.text('81'), findsOneWidget);
      await change(null);
      expect(find.text('74'), findsOneWidget);
      expect(find.text('81'), findsNothing);
    },
  );
}
