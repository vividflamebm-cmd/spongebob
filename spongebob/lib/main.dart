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
  final app = await initializeTapline(() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    return FirebaseAccounts(FirebaseAuth.instance, FirebaseFirestore.instance);
  });
  runApp(app);
}

Future<TaplineApp> initializeTapline(
  Future<Accounts> Function() initialize,
) async {
  try {
    return TaplineApp(accounts: await initialize());
  } on UnsupportedError {
    return const TaplineApp();
  } on PlatformException catch (e) {
    debugPrint('Firebase native channel unavailable: ${e.code}');
  } on MissingPluginException {
    debugPrint('Firebase native plugin missing');
  } on FirebaseException catch (e) {
    debugPrint('Firebase initialization failed: ${e.code}');
    return const TaplineApp(
      startupWarning: 'Cloud accounts are unavailable. Using guest mode.',
    );
  }
  return const TaplineApp(
    startupWarning: 'Guest mode · Firebase could not connect. Fully close and rebuild the app.',
  );
}
