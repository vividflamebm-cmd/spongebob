import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spongebob/data/personal_store.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Account {
  const Account(this.uid, this.email);
  final String uid, email;
  String get name => email.split('@').first;
  String get initials => name.characters.take(2).toString().toUpperCase();
}

abstract interface class Accounts {
  Stream<Account?> get changes;
  PersonalStore store(String uid);
  Future<void> signIn(String email, String password);
  Future<void> register(String email, String password);
  Future<void> reset(String email);
  Future<void> signOut();
  Future<void> delete(String uid, String password);
}

class FirebaseAccounts implements Accounts {
  FirebaseAccounts(this._auth, this.db);
  final FirebaseFirestore db;
  @override
  FirestoreStore store(String uid) => FirestoreStore(db, uid);
  final FirebaseAuth _auth;
  @override
  Stream<Account?> get changes => _auth.authStateChanges().map(
    (user) => user == null ? null : Account(user.uid, user.email ?? 'User'),
  );
  @override
  Future<void> signIn(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  @override
  Future<void> register(String email, String password) async {
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> reset(String email) =>
      _auth.sendPasswordResetEmail(email: email);
  @override
  Future<void> signOut() => _auth.signOut();
  @override
  Future<void> delete(String uid, String password) async {
    final user = _auth.currentUser;
    if (user == null || user.uid != uid || user.email == null) {
      throw FirebaseAuthException(code: 'user-token-expired');
    }
    await user.reauthenticateWithCredential(
      EmailAuthProvider.credential(email: user.email!, password: password),
    );
    await store(uid).clear();
    await user.delete();
  }
}

class AccountScope extends InheritedWidget {
  const AccountScope({
    super.key,
    required this.accounts,
    required this.account,
    required super.child,
  });
  final Accounts? accounts;
  final Account? account;
  static AccountScope? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AccountScope>();
  @override
  bool updateShouldNotify(AccountScope oldWidget) =>
      account != oldWidget.account || accounts != oldWidget.accounts;
}
