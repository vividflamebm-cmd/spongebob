import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/shared/widgets/gauge_ring.dart';

class WaterDial extends StatelessWidget {
  const WaterDial({
    super.key,
    required this.score,
    this.onTap,
    this.size = 218,
  });
  final int score;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Semantics(
        button: onTap != null,
        label: onTap == null ? null : 'View results',
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: size,
            height: size,
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.white, Color(0xFFE2DDF7)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x99B9ADD4),
                  blurRadius: 23,
                  offset: Offset(10, 12),
                ),
                BoxShadow(
                  color: Colors.white,
                  blurRadius: 18,
                  offset: Offset(-10, -10),
                ),
              ],
            ),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFC4B9E6),
                    AppColors.background,
                    Colors.white,
                  ],
                ),
              ),
              child: GaugeRing(
                size: size - 32,
                progress: score / 100,
                stroke: size * .068,
                startAngle: 3 * math.pi / 4,
                colors: const [
                  Color(0xFF495DFC),
                  Color(0xFF9844F7),
                  Color(0xFFFF748D),
                  Color(0xFF495DFC),
                ],
                trackColor: Colors.transparent,
                child: FractionallySizedBox(
                  widthFactor: .61,
                  heightFactor: .61,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'WATER SCORE',
                          style: AppText.label.copyWith(
                            color: AppColors.violetDeep,
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          '$score',
                          style: AppText.display.copyWith(
                            fontSize: 68,
                            letterSpacing: -3,
                          ),
                        ),
                        const Text('out of 100', style: AppText.body),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
