import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/shared/painters/hero_scene_painter.dart';
import 'package:spongebob/shared/widgets/hero_card.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';

/// "Best window now" banner: the routine the app wants you to run next.
class BestWindowCard extends StatelessWidget {
  const BestWindowCard({
    super.key,
    required this.title,
    required this.stats,
    this.onTap,
  });

  final String title;
  final List<(String, String)> stats;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return HeroCard(
      scene: HeroScene.shower,
      height: 178,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PillBadge(
            'Best window now',
            tone: PillTone.light,
            dot: true,
            uppercase: true,
          ),
          const Spacer(),
          Text(
            title,
            style: AppText.display.copyWith(fontSize: 26, color: Colors.white),
          ),
          const SizedBox(height: AppDimens.sm),
          Row(
            children: [
              for (final stat in stats) ...[
                Padding(
                  padding: const EdgeInsets.only(right: AppDimens.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        stat.$1.toUpperCase(),
                        style: AppText.label.copyWith(
                          fontSize: 8.5,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        stat.$2,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
