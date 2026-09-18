import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/water_reading.dart';
import 'package:spongebob/shared/painters/hero_scene_painter.dart';
import 'package:spongebob/shared/widgets/hero_card.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';

/// Grade banner at the top of a finished read.
class ResultHero extends StatelessWidget {
  const ResultHero({super.key, required this.reading});

  final WaterReading reading;

  @override
  Widget build(BuildContext context) {
    return HeroCard(
      scene: HeroScene.faucet,
      height: 214,
      scrimOpacity: 0.62,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (reading.safeToDrink)
            const PillBadge(
              'Safe to drink',
              tone: PillTone.light,
              dot: true,
              uppercase: true,
            ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${reading.grade}',
                style: AppText.display.copyWith(
                  fontSize: 56,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: AppDimens.sm),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  'GRADE',
                  style: AppText.label.copyWith(color: Colors.white70),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _DeltaBadge(delta: reading.gradeDelta),
              ),
            ],
          ),
          const SizedBox(height: AppDimens.sm),
          Text(
            '${reading.band.label} · ${reading.hardnessPpm} ppm',
            style: AppText.title.copyWith(fontSize: 18, color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            '${reading.tap} feed · ${reading.channelCount} channels · '
            '${reading.dayLabel} ${reading.takenAtLabel}',
            style: AppText.sub.copyWith(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _DeltaBadge extends StatelessWidget {
  const _DeltaBadge({required this.delta});

  final int delta;

  @override
  Widget build(BuildContext context) {
    final improved = delta >= 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: improved ? const Color(0xFF2E9C74) : const Color(0xFFD2544C),
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            improved
                ? Icons.arrow_upward_rounded
                : Icons.arrow_downward_rounded,
            size: 13,
            color: Colors.white,
          ),
          const SizedBox(width: 3),
          Text(
            '${delta.abs()}',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
