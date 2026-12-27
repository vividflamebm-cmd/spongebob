import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';

/// Round avatar. Household owners get the brand gradient, everyone
/// else a quiet wash.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar(
    this.initials, {
    super.key,
    this.size = 40,
    this.highlighted = true,
    this.onTap,
  });

  final String initials;
  final double size;
  final bool highlighted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: highlighted
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.white, Color(0xFFDFD3FF)],
                )
              : null,
          color: highlighted ? null : AppColors.surfaceAlt,
          shape: BoxShape.circle,
          boxShadow: highlighted ? AppColors.cardShadow : null,
        ),
        child: Text(
          initials,
          style: TextStyle(
            fontSize: size * 0.34,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.2,
            color: highlighted ? AppColors.violetDeep : AppColors.inkSoft,
          ),
        ),
      ),
    );
  }
}
