import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';

/// Rounded tinted icon square used on the left of list rows.
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    this.background = AppColors.blueWash,
    this.foreground = AppColors.blue,
    this.size = AppDimens.iconTile,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(background, foreground, 0.52)!, foreground],
        ),
        boxShadow: [
          BoxShadow(
            color: foreground.withValues(alpha: .22),
            offset: const Offset(0, 4),
            blurRadius: 7,
          ),
        ],
        borderRadius: BorderRadius.circular(AppDimens.radiusSm + 2),
      ),
      child: Icon(icon, size: size * 0.55, color: Colors.white),
    );
  }
}

/// Icon + title + subtitle + trailing. The shape shared by the device list,
/// saved taps and the shelf list.
class IconListRow extends StatelessWidget {
  const IconListRow({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon,
    this.leading,
    this.trailing,
    this.iconBackground = AppColors.blueWash,
    this.iconForeground = AppColors.blue,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppDimens.md,
      vertical: AppDimens.ms,
    ),
  });

  final String title;
  final String subtitle;
  final IconData? icon;
  final Widget? leading;
  final Widget? trailing;
  final Color iconBackground;
  final Color iconForeground;
  final VoidCallback? onTap;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimens.radiusLg),
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            if (leading != null)
              leading!
            else if (icon != null)
              IconTile(
                icon: icon!,
                background: iconBackground,
                foreground: iconForeground,
              ),
            if (leading != null || icon != null)
              const SizedBox(width: AppDimens.ms),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: AppText.cardTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppText.sub,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: AppDimens.sm),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}
