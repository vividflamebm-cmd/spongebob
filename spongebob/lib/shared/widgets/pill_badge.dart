import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';

enum PillTone { neutral, teal, amber, danger, success, light, dark }

/// Small status capsule: optional leading dot or icon plus a tracked label.
class PillBadge extends StatelessWidget {
  const PillBadge(
    this.label, {
    super.key,
    this.tone = PillTone.neutral,
    this.dot = false,
    this.icon,
    this.uppercase = false,
  });

  final String label;
  final PillTone tone;
  final bool dot;
  final IconData? icon;
  final bool uppercase;

  Color get _background => switch (tone) {
        PillTone.neutral => AppColors.surfaceAlt,
        PillTone.teal => AppColors.tealWash,
        PillTone.amber => AppColors.amberWash,
        PillTone.danger => AppColors.dangerWash,
        PillTone.success => AppColors.successWash,
        PillTone.light => Colors.white,
        PillTone.dark => AppColors.ink,
      };

  Color get _foreground => switch (tone) {
        PillTone.neutral => AppColors.inkSoft,
        PillTone.teal => AppColors.tealDeep,
        PillTone.amber => AppColors.amber,
        PillTone.danger => AppColors.danger,
        PillTone.success => AppColors.success,
        PillTone.light => AppColors.ink,
        PillTone.dark => Colors.white,
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dot || icon != null ? 9 : 11,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: _foreground,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ] else if (icon != null) ...[
            Icon(icon, size: 13, color: _foreground),
            const SizedBox(width: 5),
          ],
          Text(
            uppercase ? label.toUpperCase() : label,
            style: TextStyle(
              fontSize: uppercase ? 9.5 : 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: uppercase ? 1.2 : 0,
              color: _foreground,
            ),
          ),
        ],
      ),
    );
  }
}
