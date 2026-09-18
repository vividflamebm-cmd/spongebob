import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';

/// Small three-line metric tile. Used in a row of three on trends, the profile
/// and the live read screen.
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    this.sub,
    this.unit,
    this.valueColor,
    this.subColor,
    this.labelFirst = true,
    this.dark = false,
    this.align = CrossAxisAlignment.start,
  });

  final String label;
  final String value;
  final String? sub;
  final String? unit;
  final Color? valueColor;
  final Color? subColor;
  final bool labelFirst;
  final bool dark;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) {
    final labelWidget = Text(
      label.toUpperCase(),
      style: AppText.label.copyWith(
        color: dark ? AppColors.darkMuted : AppColors.muted,
      ),
    );

    final valueWidget = Row(
      mainAxisAlignment: align == CrossAxisAlignment.center
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          value,
          style: AppText.metric.copyWith(
            color: valueColor ?? (dark ? Colors.white : AppColors.ink),
          ),
        ),
        if (unit != null) ...[
          const SizedBox(width: 3),
          Text(
            unit!,
            style: AppText.unit.copyWith(
              color: dark ? AppColors.darkMuted : AppColors.muted,
            ),
          ),
        ],
      ],
    );

    return Column(
      crossAxisAlignment: align,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (labelFirst) ...[
          labelWidget,
          const SizedBox(height: 6),
          valueWidget,
        ] else ...[
          valueWidget,
          const SizedBox(height: 4),
          labelWidget,
        ],
        if (sub != null) ...[
          const SizedBox(height: 4),
          Text(
            sub!,
            style: AppText.sub.copyWith(color: subColor),
          ),
        ],
      ],
    );
  }
}

/// Row of tiles sharing one card, split by hairlines.
class StatTileRow extends StatelessWidget {
  const StatTileRow({
    super.key,
    required this.tiles,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppDimens.md,
      vertical: AppDimens.ms,
    ),
  });

  final List<StatTile> tiles;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
        boxShadow: AppColors.cardShadow,
      ),
      child: Padding(
        padding: padding,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            for (var i = 0; i < tiles.length; i++) ...[
              if (i > 0)
                Container(
                  width: 1,
                  height: 34,
                  color: AppColors.hairline,
                ),
              Expanded(child: tiles[i]),
            ],
          ],
        ),
      ),
    );
  }
}
