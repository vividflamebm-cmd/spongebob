// Temporary harness: hot-restart with a different kPage to view each screen.
import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_theme.dart';
import 'package:spongebob/data/demo_readings.dart';
import 'package:spongebob/features/capture/live_read_screen.dart';
import 'package:spongebob/features/result/read_result_screen.dart';
import 'package:spongebob/features/setup/pair_sensor_screen.dart';
import 'package:spongebob/navigation/root_shell.dart';

const int kPage = 7;

const pages = <Widget>[
  RootShell(),
  RootShell(initialIndex: 1),
  RootShell(initialIndex: 2),
  RootShell(initialIndex: 3),
  RootShell(initialIndex: 4),
  LiveReadScreen(),
  ReadResultScreen(reading: DemoReadings.latest),
  PairSensorScreen(),
];

void main() => runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: pages[kPage],
      ),
    );
