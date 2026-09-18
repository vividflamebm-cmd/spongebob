import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Symmetric sampling waveform on the live read screen.
class WaveformPainter extends CustomPainter {
  const WaveformPainter({
    required this.amplitudes,
    required this.phase,
    required this.gradient,
  });

  /// Base heights, 0..1, one per bar.
  final List<double> amplitudes;

  /// Animation value 0..1 used to breathe the bars.
  final double phase;
  final Gradient gradient;

  @override
  void paint(Canvas canvas, Size size) {
    if (amplitudes.isEmpty) return;

    final slot = size.width / amplitudes.length;
    final barWidth = slot * 0.55;
    final centerY = size.height / 2;
    final paint = Paint()..shader = gradient.createShader(Offset.zero & size);

    for (var i = 0; i < amplitudes.length; i++) {
      final wobble = math.sin((phase * math.pi * 2) + i * 0.7) * 0.14;
      final level = (amplitudes[i] + wobble).clamp(0.16, 1.0);
      final height = size.height * level;
      final left = slot * i + (slot - barWidth) / 2;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, centerY - height / 2, barWidth, height),
          Radius.circular(barWidth / 2),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant WaveformPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.amplitudes != amplitudes;
}
