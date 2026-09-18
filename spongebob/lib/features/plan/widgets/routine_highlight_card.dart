import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/routine.dart';
import 'package:spongebob/shared/painters/hero_scene_painter.dart';
import 'package:spongebob/shared/widgets/hero_card.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';

/// The routine the whole plan is built around today.
class RoutineHighlightCard extends StatelessWidget {
  const RoutineHighlightCard({super.key, required this.highlight, this.onTap});

  final RoutineHighlight highlight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return HeroCard(
      scene: HeroScene.bottles,
      height: 168,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PillBadge(
            highlight.badge,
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
                      highlight.area.label,
                      style: AppText.display.copyWith(
                        fontSize: 26,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      highlight.recipe,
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
                    highlight.savingLabel,
                    style: AppText.display.copyWith(
                      fontSize: 30,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    highlight.savingCaption.toUpperCase(),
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
