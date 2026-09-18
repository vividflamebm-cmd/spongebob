import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_dimens.dart';
import 'package:spongebob/shared/painters/hero_scene_painter.dart';

/// Illustrated banner with a legibility scrim and free-form overlay content.
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    required this.scene,
    required this.height,
    required this.child,
    this.onTap,
    this.radius = AppDimens.radiusLg,
    this.scrimOpacity = 0.55,
  });

  final HeroScene scene;
  final double height;
  final Widget child;
  final VoidCallback? onTap;
  final double radius;
  final double scrimOpacity;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: height,
        child: ClipRRect(
          borderRadius: borderRadius,
          child: Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(gradient: scene.gradient),
              ),
              CustomPaint(painter: HeroScenePainter(scene)),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.12),
                      Colors.black.withValues(alpha: scrimOpacity),
                    ],
                    stops: const [0.35, 1],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppDimens.md),
                child: child,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
