import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';

/// Round icon button used in screen headers.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.dark = false,
    this.foreground,
    this.background,
    this.size = 36,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool dark;
  final Color? foreground;
  final Color? background;
  final double size;

  @override
  Widget build(BuildContext context) {
    final bg = background ?? (dark ? AppColors.darkSurface : AppColors.surface);
    final fg = foreground ?? (dark ? Colors.white : AppColors.ink);
    return Material(
      color: bg,
      shape: const CircleBorder(),
      elevation: dark ? 0 : 1,
      shadowColor: const Color(0x141C3B44),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(icon, size: 18, color: fg),
        ),
      ),
    );
  }
}

/// Header row: leading action, centred tracked caption, trailing action.
class TopBar extends StatelessWidget {
  const TopBar({
    super.key,
    this.leading,
    this.caption,
    this.trailing,
    this.dark = false,
  });

  final Widget? leading;
  final String? caption;
  final Widget? trailing;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    const slot = 40.0;
    return SizedBox(
      height: AppDimens.iconTile,
      child: Row(
        children: [
          SizedBox(
            width: slot,
            child: Align(alignment: Alignment.centerLeft, child: leading),
          ),
          Expanded(
            child: Center(
              child: caption == null
                  ? const SizedBox.shrink()
                  : Text(
                      caption!.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.6,
                        color: dark ? AppColors.darkMuted : AppColors.muted,
                      ),
                    ),
            ),
          ),
          SizedBox(
            width: slot,
            child: Align(alignment: Alignment.centerRight, child: trailing),
          ),
        ],
      ),
    );
  }
}
