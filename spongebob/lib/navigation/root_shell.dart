import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/features/home/home_screen.dart';
import 'package:spongebob/features/household/household_screen.dart';
import 'package:spongebob/features/plan/plan_screen.dart';
import 'package:spongebob/features/shelf/shelf_screen.dart';
import 'package:spongebob/features/trends/trends_screen.dart';
import 'package:spongebob/navigation/app_bottom_bar.dart';
import 'package:spongebob/navigation/app_routes.dart';

/// Tab shell. Capture, result and setup are pushed over the top of it.
class RootShell extends StatefulWidget {
  const RootShell({super.key, this.initialIndex = 0});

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
      label: 'Water',
    ),
    NavDestination(
      icon: Icons.checklist_rounded,
      activeIcon: Icons.checklist_rtl_rounded,
      label: 'Plan',
    ),
    NavDestination(
      icon: Icons.inventory_2_outlined,
      activeIcon: Icons.inventory_2_rounded,
      label: 'Shelf',
    ),
    NavDestination(
      icon: Icons.insights_outlined,
      activeIcon: Icons.insights_rounded,
      label: 'Trends',
    ),
  ];

  /// The household screen has no tab of its own; the home avatar opens it.
  static const _householdIndex = 4;

  void _select(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(
            onOpenPlan: () => _select(1),
            onOpenShelf: () => _select(2),
            onOpenProfile: () => _select(_householdIndex),
          ),
          PlanScreen(onOpenShelf: () => _select(2)),
          const ShelfScreen(),
          const TrendsScreen(),
          const HouseholdScreen(),
        ],
      ),
      floatingActionButton: _ReadButton(
        onPressed: () => AppRoutes.openLiveRead(context),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AppBottomBar(
        destinations: _destinations,
        currentIndex: _index,
        onSelected: _select,
      ),
    );
  }
}

/// Gradient capture button that starts a live read from anywhere.
class _ReadButton extends StatelessWidget {
  const _ReadButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 58,
      decoration: const BoxDecoration(
        gradient: AppColors.brandGradientDiagonal,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0x452E7FC2),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: const Center(
            child: Icon(
              Icons.play_arrow_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),
      ),
    );
  }
}
