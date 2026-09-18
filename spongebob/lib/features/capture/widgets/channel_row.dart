import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/models/sensor_channel.dart';
import 'package:spongebob/shared/widgets/progress_bars.dart';

/// One probe channel in the live read list.
class ChannelRow extends StatelessWidget {
  const ChannelRow({super.key, required this.channel});

  final SensorChannel channel;

  Color get _accent => switch (channel.status) {
        ChannelStatus.locked => AppColors.mint,
        ChannelStatus.settling => AppColors.sky,
        ChannelStatus.queued => AppColors.darkMuted,
      };

  IconData get _icon => switch (channel.status) {
        ChannelStatus.locked => Icons.check_rounded,
        ChannelStatus.settling => Icons.sync_rounded,
        ChannelStatus.queued => Icons.lock_outline_rounded,
      };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.ms),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: _accent.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: Icon(_icon, size: 14, color: _accent),
          ),
          const SizedBox(width: AppDimens.ms),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  channel.name,
                  style: AppText.cardTitle.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 2),
                Text(
                  '${channel.unit} · ${channel.status.label}',
                  style: AppText.sub.copyWith(color: AppColors.darkMuted),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 92,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  channel.value ?? '– –',
                  style: AppText.metric.copyWith(
                    fontSize: 22,
                    color: channel.status == ChannelStatus.queued
                        ? AppColors.darkMuted
                        : Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                ThinProgressBar(
                  value: channel.progress,
                  height: 4,
                  color: _accent,
                  trackColor: AppColors.darkHairline,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
