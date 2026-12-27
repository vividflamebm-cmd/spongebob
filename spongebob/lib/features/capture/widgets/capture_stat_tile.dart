import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';

/// Dark instrument tile: temperature, drift, depth.
class CaptureStatTile extends StatelessWidget {
  const CaptureStatTile({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
  });

  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.ms,
        vertical: AppDimens.ms,
      ),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
        boxShadow: const [
          BoxShadow(
            color: Color(0x660D0921),
            offset: Offset(4, 5),
            blurRadius: 9,
          ),
          BoxShadow(
            color: Color(0x553F3961),
            offset: Offset(-4, -4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label.toUpperCase(),
            style: AppText.label.copyWith(color: AppColors.darkMuted),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: AppText.metric.copyWith(color: Colors.white),
                ),
                const SizedBox(width: 2),
                Text(
                  unit,
                  style: AppText.unit.copyWith(color: AppColors.darkMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
