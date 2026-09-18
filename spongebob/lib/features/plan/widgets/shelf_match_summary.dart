import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';

/// Compact link across to the shelf, carrying the top match score.
class ShelfMatchSummary extends StatelessWidget {
  const ShelfMatchSummary({
    super.key,
    required this.productCount,
    required this.swaps,
    required this.averageMatch,
    required this.topMatch,
    this.onTap,
  });

  final int productCount;
  final int swaps;
  final int averageMatch;
  final int topMatch;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppDimens.md),
      child: Row(
        children: [
          const IconTile(icon: Icons.local_drink_outlined),
          const SizedBox(width: AppDimens.ms),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Shelf match', style: AppText.cardTitle),
                const SizedBox(height: 2),
                Text(
                  '$productCount products · $swaps swaps · avg $averageMatch',
                  style: AppText.sub,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('$topMatch', style: AppText.number.copyWith(fontSize: 23)),
              Text('TOP PICK', style: AppText.label.copyWith(fontSize: 8.5)),
            ],
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.faint,
            size: 20,
          ),
        ],
      ),
    );
  }
}
