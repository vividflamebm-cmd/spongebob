import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/shared/widgets/app_card.dart';

/// Slim paired-device strip under the grade card.
class DeviceStatusCard extends StatelessWidget {
  const DeviceStatusCard({
    super.key,
    required this.name,
    required this.detail,
    required this.batteryPercent,
    this.onTap,
  });

  final String name;
  final String detail;
  final int batteryPercent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.md,
        vertical: AppDimens.ms,
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppDimens.ms),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(name, style: AppText.cardTitle),
                const SizedBox(height: 2),
                Text(detail, style: AppText.sub),
              ],
            ),
          ),
          const Icon(
            Icons.battery_5_bar_rounded,
            size: 16,
            color: AppColors.muted,
          ),
          const SizedBox(width: 4),
          Text(
            '$batteryPercent%',
            style: AppText.sub.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
