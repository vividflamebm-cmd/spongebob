import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';

/// One destination in the tab bar.
class NavDestination {
  const NavDestination({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// Four tabs with a notch in the middle for the read button. The household
/// screen is reached from the avatar in the home header rather than a fifth tab.
class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    super.key,
    required this.destinations,
    required this.currentIndex,
    required this.onSelected,
  });

  final List<NavDestination> destinations;
  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final half = destinations.length ~/ 2;

    return BottomAppBar(
      color: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      shadowColor: const Color(0x141C3B44),
      elevation: 8,
      shape: const CircularNotchedRectangle(),
      notchMargin: 9,
      height: 62 + bottomInset,
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Row(
        children: [
          for (var i = 0; i < destinations.length; i++) ...[
            if (i == half) const SizedBox(width: 74),
            Expanded(
              child: _NavButton(
                destination: destinations[i],
                selected: i == currentIndex,
                onTap: () => onSelected(i),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final NavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.ink : AppColors.muted;
    return InkResponse(
      onTap: onTap,
      radius: 38,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            selected ? destination.activeIcon : destination.icon,
            size: 21,
            color: color,
          ),
          const SizedBox(height: 4),
          Text(
            destination.label,
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              letterSpacing: 0.2,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
