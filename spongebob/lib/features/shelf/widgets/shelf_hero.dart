import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/shared/painters/hero_scene_painter.dart';
import 'package:spongebob/shared/widgets/hero_card.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';

/// Shelf summary banner: how many products are matched and how well.
class ShelfHero extends StatelessWidget {
  const ShelfHero({
    super.key,
    required this.waterLabel,
    required this.productCount,
    required this.swaps,
    required this.samples,
    required this.averageMatch,
  });

  final String waterLabel;
  final int productCount;
  final int swaps;
  final int samples;
  final int averageMatch;

  @override
  Widget build(BuildContext context) {
    return HeroCard(
      scene: HeroScene.shelf,
      height: 156,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PillBadge(
            waterLabel,
            tone: PillTone.light,
            dot: true,
            uppercase: true,
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Your products',
                      style: AppText.display.copyWith(
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$productCount on shelf · $swaps swaps · $samples sample',
                      style: AppText.sub.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimens.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$averageMatch',
                    style: AppText.display.copyWith(
                      fontSize: 30,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'AVG MATCH',
                    style: AppText.label.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
