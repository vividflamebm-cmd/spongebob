import 'package:spongebob/data/personal_store.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spongebob/app.dart';
import 'package:spongebob/features/account/account.dart';

class TestAccounts implements Accounts {
  final events = StreamController<Account?>.broadcast();
  final stores = <String, TestStore>{};
  @override
  TestStore store(String uid) => stores.putIfAbsent(uid, TestStore.new);
  String? lastAction;
  @override
  Stream<Account?> get changes => events.stream;
  @override
  Future<void> register(String email, String password) async {
    lastAction = 'register';
    events.add(Account('1', email));
  }

  @override
  Future<void> signIn(String email, String password) async {
    lastAction = 'signIn';
    events.add(Account('1', email));
  }

  @override
  Future<void> reset(String email) async {
    lastAction = 'reset $email';
  }

  @override
  Future<void> signOut() async {
    lastAction = 'signOut';
    events.add(null);
  }

  @override
  Future<void> delete(String uid, String password) async {
    lastAction = 'delete';
    events.add(null);
  }
}

void main() {
  testWidgets('guest can register, sign out, reset, sign in and delete', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(375, 812)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final accounts = TestAccounts();
    addTearDown(accounts.events.close);
    await tester.pumpWidget(TaplineApp(accounts: accounts));
    Future<void> tap(String label) async {
      final target = find.text(label).last;
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    const email = 'sam@example.com';
    const entry = 'Sign in or create account';
    final fields = find.byType(TextFormField);
    await tap('G');
    await tap(entry);
    await tap('Create account');
    await tap('Create account');
    expect(find.text('Enter a valid email address.'), findsOneWidget);
    await tester.enterText(fields.first, email);
    await tester.enterText(fields.last, 'test-only');
    await tap('Create account');
    expect(accounts.lastAction, 'register');
    expect(find.text(email), findsOneWidget);
    expect(find.text('SA'), findsOneWidget);
    await tap('Manage account');
    await tap('Sign out');
    expect(accounts.lastAction, 'signOut');
    await tap(entry);
    await tap('Forgot password?');
    await tester.enterText(fields.first, email);
    await tap('Send reset link');
    expect(accounts.lastAction, 'reset $email');
    await tap(entry);
    await tester.enterText(fields.first, email);
    await tester.enterText(fields.last, 'test-only');
    await tap('Sign in');
    expect(accounts.lastAction, 'signIn');
    await tap('Manage account');
    await tap('Delete account');
    await tester.enterText(fields.first, 'test-only');
    await tap('Permanently delete account');
    expect(accounts.lastAction, 'delete');
    expect(find.text('Guest'), findsOneWidget);
  });
}

class TestStore implements PersonalStore {
  final data = <String, dynamic>{};
  final readings = <Measurement>[];
  final changes = StreamController<void>.broadcast();
  @override
  Stream<Fields> get profile async* {
    yield {...data};
    await for (final _ in changes.stream) {
      yield {...data};
    }
  }

  @override
  Stream<List<Measurement>> history(int count) async* {
    yield readings.take(count).toList();
    await for (final _ in changes.stream) {
      yield readings.take(count).toList();
    }
  }

  @override
  Future<void> update(Fields fields) async {
    data.addAll(fields);
    changes.add(null);
  }

  @override
  Future<void> bookmark(String id, bool save) async {
    final ids = List<String>.from(data['products'] ?? []);
    if (save) {
      ids.add(id);
    } else {
      ids.remove(id);
    }
    await update({'products': ids});
  }

  @override
  Future<void> record(Measurement reading) async {
    readings.insert(0, reading);
    changes.add(null);
  }
}
