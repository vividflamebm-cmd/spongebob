import 'package:flutter/material.dart';

import 'package:spongebob/data/demo_readings.dart';
import 'package:spongebob/features/capture/live_read_screen.dart';
import 'package:spongebob/features/result/read_result_screen.dart';
import 'package:spongebob/features/setup/pair_sensor_screen.dart';
import 'package:spongebob/models/water_reading.dart';

/// Full-screen flows that sit on top of the tab shell.
abstract final class AppRoutes {
  static Future<void> openLiveRead(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const LiveReadScreen(),
      ),
    );
  }

  static Future<void> openResult(
    BuildContext context, {
    WaterReading reading = DemoReadings.latest,
    bool replace = false,
  }) {
    final route = MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => ReadResultScreen(reading: reading),
    );
    return replace
        ? Navigator.of(context).pushReplacement(route)
        : Navigator.of(context).push(route);
  }

  static Future<void> openPairSensor(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const PairSensorScreen()),
    );
  }

  /// Placeholder for the many secondary destinations the concept hints at.
  static void showSoon(BuildContext context, String what) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$what is not wired up yet')));
  }
}
