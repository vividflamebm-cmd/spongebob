import 'package:spongebob/features/account/personal_area.dart';
import 'package:spongebob/features/account/account.dart';
import 'package:flutter/material.dart';

import 'package:spongebob/features/home/home_screen.dart';
import 'package:spongebob/features/household/household_screen.dart';
import 'package:spongebob/features/plan/plan_screen.dart';
import 'package:spongebob/features/shelf/shelf_screen.dart';
import 'package:spongebob/features/trends/trends_screen.dart';
import 'package:spongebob/navigation/app_bottom_bar.dart';

/// Tab shell. Capture, result and setup are pushed over the top of it.
class RootShell extends StatefulWidget {
  const RootShell({super.key, this.initialIndex = 0, this.startupWarning});
  final String? startupWarning;

  /// Which tab to open on; the household screen is index 4.
  final int initialIndex;

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  late int _index = widget.initialIndex;

  static const _destinations = [
    NavDestination(
      icon: Icons.water_drop_outlined,
      activeIcon: Icons.water_drop_rounded,
      label: 'Home',
    ),
    NavDestination(
      icon: Icons.checklist_rounded,
      activeIcon: Icons.checklist_rtl_rounded,
      label: 'Plan',
    ),
    NavDestination(
      icon: Icons.insights_outlined,
      activeIcon: Icons.insights_rounded,
      label: 'Trends',
    ),
    NavDestination(
      icon: Icons.inventory_2_outlined,
      activeIcon: Icons.inventory_2_rounded,
      label: 'Shelf',
    ),
  ];

  /// The household screen has no tab of its own; the home avatar opens it.
  static const _householdIndex = 4;

  @override
  void initState() {
    super.initState();
    final warning = widget.startupWarning;
    if (warning != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(warning),
            duration: const Duration(seconds: 8),
            showCloseIcon: true,
          ),
        );
      });
    }
  }

  int _previousTab = 0;
  void _openProfile() {
    _previousTab = _index;
    _select(_householdIndex);
  }

  void _closeProfile() => _select(_previousTab);
  void _select(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final scope = AccountScope.of(context);
    final uid = scope?.account?.uid;
    return PopScope(
      canPop: _index != _householdIndex,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _index == _householdIndex) _closeProfile();
      },
      child: Scaffold(
        body: uid != null
            ? PersonalArea(
                key: ValueKey(uid),
                uid: uid,
                accounts: scope!.accounts!,
                index: _index,
                onOpenProfile: _openProfile,
                onCloseProfile: _closeProfile,
              )
            : IndexedStack(
                index: _index,
                children: [
                  HomeScreen(onOpenProfile: _openProfile),
                  PlanScreen(
                    onOpenShelf: () => _select(3),
                    onOpenProfile: _openProfile,
                  ),
                  TrendsScreen(onOpenProfile: _openProfile),
                  ShelfScreen(onOpenProfile: _openProfile),
                  HouseholdScreen(
                    key: ValueKey(AccountScope.of(context)?.account?.uid),
                    onBack: _closeProfile,
                  ),
                ],
              ),
        bottomNavigationBar: AppBottomBar(
          destinations: _destinations,
          currentIndex: _index,
          onSelected: _select,
        ),
      ),
    );
  }
}
