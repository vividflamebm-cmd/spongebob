import 'package:spongebob/features/account/account.dart';
import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_theme.dart';
import 'package:spongebob/navigation/root_shell.dart';

/// TapLine — a pocket water checker that turns tap readings into daily calls.
class TaplineApp extends StatelessWidget {
  const TaplineApp({super.key, this.accounts, this.startupWarning});
  final String? startupWarning;
  final Accounts? accounts;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TapLine',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: StreamBuilder<Account?>(
        stream: accounts?.changes,
        builder: (context, snapshot) => AccountScope(
          accounts: accounts,
          account: snapshot.data,
          child: RootShell(startupWarning: startupWarning),
        ),
      ),
    );
  }
}
