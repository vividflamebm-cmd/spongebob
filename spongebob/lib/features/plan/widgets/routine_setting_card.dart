import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/routine.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/icon_list_row.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';
import 'package:spongebob/shared/widgets/progress_bars.dart';

/// One appliance or habit tuned to the current water, with its dose meter.
class RoutineSettingCard extends StatelessWidget {
  const RoutineSettingCard({super.key, required this.setting, this.onTap});

  final RoutineSetting setting;
  final VoidCallback? onTap;

  bool get _needsAction => setting.status == RoutineStatus.needsAction;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppDimens.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconTile(
                icon: setting.icon,
                background: _needsAction
                    ? AppColors.amberWash
                    : AppColors.violetWash,
                foreground: _needsAction
                    ? AppColors.amber
                    : AppColors.violetDeep,
              ),
              const SizedBox(width: AppDimens.ms),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(setting.name, style: AppText.cardTitle),
                    const SizedBox(height: 2),
                    Text(
                      setting.detail,
                      style: AppText.sub,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimens.sm),
              PillBadge(
                setting.statusLabel,
                tone: _needsAction ? PillTone.amber : PillTone.teal,
                uppercase: true,
              ),
            ],
          ),
          const SizedBox(height: AppDimens.md),
          SegmentedBar(
            total: setting.steps,
            filled: setting.filledSteps,
            gradient: _needsAction
                ? const LinearGradient(
                    colors: [AppColors.amber, Color(0xFFE0A857)],
                  )
                : AppColors.brandGradient,
          ),
          const SizedBox(height: AppDimens.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  setting.leftLabel,
                  style: AppText.sub.copyWith(fontSize: 10),
                ),
              ),
              Text(
                setting.centerLabel,
                style: AppText.sub.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.inkSoft,
                ),
              ),
              Expanded(
                child: Text(
                  setting.rightLabel,
                  textAlign: TextAlign.right,
                  style: AppText.sub.copyWith(fontSize: 10),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
