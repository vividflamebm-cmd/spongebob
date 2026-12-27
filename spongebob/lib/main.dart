import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:spongebob/app.dart';
import 'package:spongebob/features/account/account.dart';
import 'package:spongebob/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  Accounts? accounts;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    accounts = FirebaseAccounts(
      FirebaseAuth.instance,
      FirebaseFirestore.instance,
    );
  } on UnsupportedError {
    // The generated project currently covers Android and iOS.
  } on FirebaseException catch (e) {
    debugPrint('Account initialization failed (${e.code})');
  }
  runApp(TaplineApp(accounts: accounts));
}
