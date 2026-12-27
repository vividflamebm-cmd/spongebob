import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/models/trend.dart';

/// Reads-per-day columns with the hardness line laid over them.
class TrendChartPainter extends CustomPainter {
  const TrendChartPainter({required this.points, required this.animation});

  final List<TrendPoint> points;

  /// 0..1 grow-in progress.
  final double animation;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    final slot = size.width / points.length;
    final barWidth = slot * 0.46;
    final maxReads = points.map((p) => p.reads).reduce((a, b) => a > b ? a : b);
    final maxHardness = points
        .map((p) => p.hardnessPpm)
        .reduce((a, b) => a > b ? a : b);
    final minHardness = points
        .map((p) => p.hardnessPpm)
        .reduce((a, b) => a < b ? a : b);
    final hardnessSpan = (maxHardness - minHardness).clamp(1, 1 << 20);

    final barTop = size.height * 0.22;
    final barArea = size.height - barTop;

    // Columns.
    for (var i = 0; i < points.length; i++) {
      final isLast = i == points.length - 1;
      final ratio = points[i].reads / maxReads;
      final height = barArea * ratio * animation;
      final left = slot * i + (slot - barWidth) / 2;
      final rect = Rect.fromLTWH(left, size.height - height, barWidth, height);
      final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(7));
      if (isLast) {
        canvas.drawRRect(
          rrect,
          Paint()
            ..shader = const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.violet, AppColors.blue],
            ).createShader(rect),
        );
      } else {
        canvas.drawRRect(
          rrect,
          Paint()..color = AppColors.track.withValues(alpha: 0.75),
        );
      }
    }

    // Reads tag over the highlighted column.
    final lastCenter = slot * (points.length - 1) + slot / 2;
    final lastHeight = barArea * (points.last.reads / maxReads) * animation;
    final tag = TextPainter(
      text: TextSpan(
        text: '${points.last.reads} reads',
        style: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tag.paint(
      canvas,
      Offset(
        (lastCenter - tag.width / 2).clamp(0.0, size.width - tag.width),
        size.height - lastHeight - tag.height - 4,
      ),
    );

    // Hardness line.
    final linePoints = <Offset>[];
    for (var i = 0; i < points.length; i++) {
      final t = (points[i].hardnessPpm - minHardness) / hardnessSpan;
      final y = barTop * 0.35 + (1 - t) * (size.height * 0.36);
      linePoints.add(Offset(slot * i + slot / 2, y));
    }

    final path = Path()..moveTo(linePoints.first.dx, linePoints.first.dy);
    for (var i = 1; i < linePoints.length; i++) {
      path.lineTo(linePoints[i].dx, linePoints[i].dy);
    }

    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width * animation, size.height));
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.amber
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    for (final point in linePoints) {
      canvas.drawCircle(point, 3, Paint()..color = AppColors.amber);
      canvas.drawCircle(point, 1.6, Paint()..color = AppColors.surface);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant TrendChartPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.points != points;
}
