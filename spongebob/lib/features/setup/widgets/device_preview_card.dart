import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/shared/painters/hero_scene_painter.dart';
import 'package:spongebob/shared/widgets/hero_card.dart';
import 'package:spongebob/shared/widgets/pill_badge.dart';

/// Live camera-ish preview of the probe being dipped, with the discovered
/// device and its signal.
class DevicePreviewCard extends StatelessWidget {
  const DevicePreviewCard({
    super.key,
    required this.deviceName,
    required this.address,
    required this.signalDbm,
  });

  final String deviceName;
  final String address;
  final int signalDbm;

  int get _bars {
    if (signalDbm >= -50) return 4;
    if (signalDbm >= -65) return 3;
    if (signalDbm >= -80) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return HeroCard(
      scene: HeroScene.probe,
      height: 196,
      scrimOpacity: 0.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Align(
            alignment: Alignment.centerRight,
            child: PillBadge(
              'Found',
              tone: PillTone.light,
              dot: true,
              uppercase: true,
            ),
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
                      deviceName,
                      style: AppText.display.copyWith(
                        fontSize: 22,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '$address · $signalDbm dBm',
                      style: AppText.sub.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              _SignalBars(bars: _bars),
            ],
          ),
        ],
      ),
    );
  }
}

class _SignalBars extends StatelessWidget {
  const _SignalBars({required this.bars});

  final int bars;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 1; i <= 4; i++)
          Container(
            width: 4,
            height: 5.0 + i * 4,
            margin: const EdgeInsets.only(left: 3),
            decoration: BoxDecoration(
              color: i <= bars
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
      ],
    );
  }
}
