import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/shared/painters/waveform_painter.dart';

/// Breathing waveform that stands in for the probe's raw signal.
class SamplingWaveform extends StatefulWidget {
  const SamplingWaveform({super.key, this.height = 92, this.bars = 26});

  final double height;
  final int bars;

  @override
  State<SamplingWaveform> createState() => _SamplingWaveformState();
}

class _SamplingWaveformState extends State<SamplingWaveform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat();

  late final List<double> _amplitudes = _seedAmplitudes(widget.bars);

  static List<double> _seedAmplitudes(int count) {
    final rng = math.Random(42);
    return List<double>.generate(
      count,
      (i) => 0.34 + rng.nextDouble() * 0.6,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            size: Size.infinite,
            painter: WaveformPainter(
              amplitudes: _amplitudes,
              phase: _controller.value,
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [AppColors.mint, Color(0xFF52B7B0)],
              ),
            ),
          );
        },
      ),
    );
  }
}
