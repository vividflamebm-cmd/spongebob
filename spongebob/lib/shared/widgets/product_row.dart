import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/product.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';
import 'package:spongebob/shared/widgets/progress_bars.dart';

/// A shelf item with its match score. The full form (home screen) adds the
/// reason line under the bar; the compact form is used inside the shelf list.
class ProductRow extends StatelessWidget {
  const ProductRow({
    super.key,
    required this.product,
    this.compact = false,
    this.onTap,
  });

  final Product product;
  final bool compact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconTile(
              icon: _iconFor(product.category),
              background: AppColors.blueWash,
              foreground: AppColors.blue,
            ),
            const SizedBox(width: AppDimens.ms),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    product.name,
                    style: AppText.cardTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product.subtitle,
                    style: AppText.sub,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppDimens.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${product.match}',
                  style: AppText.number.copyWith(fontSize: 23),
                ),
                Text(
                  'MATCH',
                  style: AppText.label.copyWith(fontSize: 8.5),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: compact ? 10 : 12),
        Row(
          children: [
            Expanded(
              child: ThinProgressBar(value: product.match / 100, height: 6),
            ),
            if (compact && product.inUse) ...[
              const SizedBox(width: AppDimens.sm),
              const PillBadge('In use', tone: PillTone.teal, uppercase: true),
            ],
          ],
        ),
        if (!compact && product.reason != null) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                'In use ${product.inUseMatch}',
                style: AppText.sub.copyWith(fontSize: 10.5),
              ),
              const Spacer(),
              Flexible(
                child: Text(
                  product.reason!,
                  textAlign: TextAlign.right,
                  style: AppText.sub.copyWith(fontSize: 10.5),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ],
    );

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppDimens.ms + 2),
      child: content,
    );
  }

  static IconData _iconFor(ProductCategory category) => switch (category) {
        ProductCategory.hair => Icons.water_drop_outlined,
        ProductCategory.skin => Icons.spa_outlined,
        ProductCategory.body => Icons.soap_outlined,
        ProductCategory.shave => Icons.content_cut_rounded,
      };
}
