import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_text.dart';

/// Tracked uppercase caption with an optional trailing action, e.g.
/// `SHELF MATCH · 6 PRODUCTS      See all ›`.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.label,
    this.actionLabel,
    this.onAction,
  });

  final String label;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(label.toUpperCase(), style: AppText.label),
        ),
        if (actionLabel != null)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onAction,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(actionLabel!, style: AppText.action),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 16,
                  color: AppColors.tealDeep,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
