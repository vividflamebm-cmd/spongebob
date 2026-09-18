import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/water_reading.dart';
import 'package:spongebob/shared/widgets/app_card.dart';

/// "Versus last read" and "versus the zone" side by side.
class ComparisonTiles extends StatelessWidget {
  const ComparisonTiles({super.key, required this.reading});

  final WaterReading reading;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _ComparisonTile(
              label: 'vs last read',
              delta: reading.hardnessDeltaPpm,
              caption: 'ppm harder · ${reading.hoursSinceLastRead}h ago',
              positiveIsGood: false,
            ),
          ),
          const SizedBox(width: AppDimens.ms),
          Expanded(
            child: _ComparisonTile(
              label: 'vs ${reading.zoneName}',
              delta: reading.zoneDeltaPpm,
              caption: 'ppm softer · ${reading.zoneHomes} homes',
              positiveIsGood: false,
            ),
          ),
        ],
      ),
    );
  }
}

class _ComparisonTile extends StatelessWidget {
  const _ComparisonTile({
    required this.label,
    required this.delta,
    required this.caption,
    required this.positiveIsGood,
  });

  final String label;
  final int delta;
  final String caption;
  final bool positiveIsGood;

  @override
  Widget build(BuildContext context) {
    final good = positiveIsGood ? delta >= 0 : delta <= 0;
    final color = good ? AppColors.success : AppColors.danger;
    return AppCard(
      padding: const EdgeInsets.all(AppDimens.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label.toUpperCase(), style: AppText.label),
          const SizedBox(height: AppDimens.sm),
          Text(
            '${delta > 0 ? '+' : ''}$delta',
            style: AppText.display.copyWith(fontSize: 28, color: color),
          ),
          const SizedBox(height: 4),
          Text(
            caption,
            style: AppText.sub.copyWith(color: color, fontSize: 10.5),
          ),
        ],
      ),
    );
  }
}
