import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/water_reading.dart';

/// Soft / Mod / Hard / Very hard strip with the current band lit up.
class HardnessScale extends StatelessWidget {
  const HardnessScale({super.key, required this.band});

  final HardnessBand band;

  @override
  Widget build(BuildContext context) {
    const bands = HardnessBand.values;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (final value in bands) ...[
              Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(right: value == bands.last ? 0 : 5),
                  decoration: BoxDecoration(
                    color: value == band ? AppColors.amber : AppColors.track,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            children: [
              for (final value in bands) ...[
                if (value != bands.first)
                  Text(' · ', style: AppText.sub.copyWith(fontSize: 9.5)),
                Text(
                  value.shortLabel,
                  style: AppText.sub.copyWith(
                    fontSize: 9.5,
                    fontWeight: value == band
                        ? FontWeight.w800
                        : FontWeight.w500,
                    color: value == band ? AppColors.amber : AppColors.muted,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
