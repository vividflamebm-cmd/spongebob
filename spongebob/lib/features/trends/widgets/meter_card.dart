import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/trend.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/progress_bars.dart';

/// Manual water-meter log: two readings and what they imply per day.
class MeterCard extends StatelessWidget {
  const MeterCard({super.key, required this.entries});

  final List<MeterEntry> entries;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0)
              const Divider(indent: AppDimens.md, endIndent: AppDimens.md),
            _MeterRow(entry: entries[i]),
          ],
        ],
      ),
    );
  }
}

class _MeterRow extends StatelessWidget {
  const _MeterRow({required this.entry});

  final MeterEntry entry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.md,
        vertical: AppDimens.md,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 74,
            child: Text(entry.label, style: AppText.cardTitle),
          ),
          Expanded(
            child: entry.fill > 0
                ? Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.sm,
                    ),
                    child: ThinProgressBar(value: entry.fill, height: 7),
                  )
                : const SizedBox.shrink(),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    entry.value,
                    style: AppText.metric.copyWith(fontSize: 18),
                  ),
                  const SizedBox(width: 3),
                  Text(entry.unit, style: AppText.unit.copyWith(fontSize: 10)),
                ],
              ),
              if (entry.sub.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  entry.sub,
                  style: AppText.sub.copyWith(
                    fontSize: 10,
                    color: AppColors.muted,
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
