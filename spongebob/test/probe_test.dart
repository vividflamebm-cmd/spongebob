import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spongebob/main.dart';
import 'package:spongebob/features/sensor/probe.dart';
import 'package:spongebob/features/sensor/sensor_screen.dart';
import 'package:spongebob/features/account/personal_editor.dart';

import 'account_test.dart' show TestStore;

class FakeProbe implements ProbeLink {
  bool closed = false;
  late VoidCallback lost;
  @override
  Future<void> scan(void Function(Probe) found) async {
    found((name: 'Test probe', id: 'sample', rssi: -54));
  }

  @override
  Future<void> stop() async {}
  @override
  Future<void> connect(Probe device, VoidCallback disconnected) async {
    lost = disconnected;
  }

  @override
  Future<Sample> read() async => {
    'ph': 7.2,
    'chlorine': 0.2,
    'tds': 130,
    'hardness': 76,
  };
  @override
  Future<void> close() async {
    closed = true;
  }
}

void main() {
  test('UART decodes split notifications and ignores an earlier request', () {
    final decoder = SampleDecoder('k');
    expect(
      decoder.add(utf8.encode('{"id":"old","ph":4}\n{"id":"k","p')),
      isNull,
    );
    expect(decoder.add(utf8.encode('h":7.4,"temperature":24}\r\n')), {
      'ph': 7.4,
      'temperature': 24,
    });
  });
  test('rejects malformed, oversized and out-of-range samples', () {
    for (final data in [
      'oops',
      '{"id":"a","ph":15}',
      '{"id":"a","score":2.5}',
      '{"id":"a","chlorine":-1}',
      '{"id":"a","tds":"100"}',
      '{"id":"a"}',
      'a' * 2049,
    ]) {
      expect(
        () => SampleDecoder('a').add(utf8.encode('$data\n')),
        throwsFormatException,
      );
    }
  });
  testWidgets(
    'missing Firebase host channel starts guest mode with a warning',
    (t) async {
      final app = await initializeTapline(
        () async => throw PlatformException(code: 'channel-error'),
      );
      await t.pumpWidget(app);
      await t.pumpAndSettle();
      expect(find.text('My water'), findsOneWidget);
      expect(find.textContaining('Firebase could not connect'), findsOneWidget);
    },
  );
  for (final guest in [true, false]) {
    testWidgets('Bluetooth scan and review, guest=$guest', (t) async {
      t.view
        ..physicalSize = const Size(360, 780)
        ..devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final probe = FakeProbe();
      final store = TestStore();
      await t.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (ctx) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  final sample = await Navigator.push<Sample>(
                    ctx,
                    MaterialPageRoute(
                      builder: (_) =>
                          SensorScreen(canImport: !guest, create: () => probe),
                    ),
                  );
                  if (!ctx.mounted || sample == null) return;
                  await showModalBottomSheet<void>(
                    context: ctx,
                    isScrollControlled: true,
                    builder: (_) => PersonalEditor(
                      store: store,
                      mode: EditorMode.reading,
                      data: const {},
                      sample: sample,
                    ),
                  );
                },
                child: const Text('Start'),
              ),
            ),
          ),
        ),
      );
      Future<void> tap(String label) async {
        final target = find.text(label);
        await t.ensureVisible(target);
        await t.tap(target);
        await t.pumpAndSettle();
      }

      await tap('Start');
      await tap('Scan for probes');
      await tap('Test probe');
      await tap('Take reading');
      expect(find.text('7.2'), findsOneWidget);
      expect(store.readings, isEmpty);
      if (guest) {
        expect(find.text('Review and save'), findsNothing);
        probe.lost();
        await t.pumpAndSettle();
        expect(find.textContaining('Connection lost'), findsOneWidget);
      } else {
        await tap('Review and save');
        await t.enterText(find.byType(TextFormField).first, 'Kitchen');
        await tap('Save');
        expect(store.readings.single.ph, 7.2);
        expect(store.readings.single.tap, 'Kitchen');
      }
      expect(probe.closed, isTrue);
    });
  }
}
