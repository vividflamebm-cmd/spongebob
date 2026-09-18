import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/features/shelf/widgets/match_tag.dart';
import 'package:spongebob/models/product.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/gauge_ring.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';
import 'package:spongebob/shared/widgets/progress_bars.dart';

/// The single best swap for the current water, with the reasoning behind it.
class TopPickCard extends StatelessWidget {
  const TopPickCard({super.key, required this.product, this.onTap});

  final Product product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppDimens.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GaugeRing(
                progress: product.match / 100,
                size: 84,
                stroke: 8,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${product.match}',
                      style: AppText.display.copyWith(fontSize: 26),
                    ),
                    Text('MATCH', style: AppText.label.copyWith(fontSize: 8)),
                  ],
                ),
              ),
              const SizedBox(width: AppDimens.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      product.name,
                      style: AppText.title.copyWith(fontSize: 17),
                    ),
                    const SizedBox(height: 3),
                    Text(product.subtitle, style: AppText.sub),
                    if (product.swapSuggested) ...[
                      const SizedBox(height: AppDimens.sm),
                      const PillBadge(
                        'Swap suggested',
                        tone: PillTone.teal,
                        icon: Icons.swap_horiz_rounded,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (product.tags.isNotEmpty) ...[
            const SizedBox(height: AppDimens.md),
            Wrap(
              spacing: AppDimens.sm,
              runSpacing: AppDimens.sm,
              children: [
                for (final tag in product.tags) MatchTag(tag),
              ],
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppDimens.md),
            child: Divider(),
          ),
          ComparisonBar(
            label: 'In use',
            value: product.inUseMatch,
            highlighted: false,
          ),
          const SizedBox(height: AppDimens.sm),
          ComparisonBar(
            label: 'Picked',
            value: product.match,
            highlighted: true,
          ),
          if (product.usageNote != null || product.savingNote != null) ...[
            const SizedBox(height: AppDimens.ms),
            Row(
              children: [
                if (product.usageNote != null)
                  Expanded(
                    child: Text(
                      product.usageNote!,
                      style: AppText.sub.copyWith(fontSize: 10.5),
                    ),
                  ),
                if (product.savingNote != null)
                  Text(
                    product.savingNote!,
                    style: AppText.sub.copyWith(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.tealDeep,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
