import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';

/// Circular progress ring used for the water grade, the product match score
/// and the cartridge life.
class GaugeRing extends StatelessWidget {
  const GaugeRing({
    super.key,
    required this.progress,
    this.size = 96,
    this.stroke = 9,
    this.colors = const [AppColors.blue, AppColors.teal],
    this.trackColor = AppColors.track,
    this.child,
  });

  /// 0..1.
  final double progress;
  final double size;
  final double stroke;
  final List<Color> colors;
  final Color trackColor;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: progress.clamp(0.0, 1.0)),
        duration: const Duration(milliseconds: 750),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) {
          return CustomPaint(
            painter: _GaugePainter(
              progress: value,
              stroke: stroke,
              colors: colors,
              trackColor: trackColor,
            ),
            child: Center(child: child),
          );
        },
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  const _GaugePainter({
    required this.progress,
    required this.stroke,
    required this.colors,
    required this.trackColor,
  });

  final double progress;
  final double stroke;
  final List<Color> colors;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final inset = stroke / 2;
    final arcRect = Rect.fromLTWH(
      inset,
      inset,
      size.width - stroke,
      size.height - stroke,
    );

    canvas.drawArc(
      arcRect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );

    if (progress <= 0) return;

    canvas.drawArc(
      arcRect,
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      Paint()
        ..shader = SweepGradient(
          startAngle: 0,
          endAngle: math.pi * 2,
          colors: colors.length == 1 ? [colors.first, colors.first] : colors,
          transform: const GradientRotation(-math.pi / 2),
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.stroke != stroke ||
      oldDelegate.colors != colors;
}
