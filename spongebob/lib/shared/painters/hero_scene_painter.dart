import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Illustrated stand-ins for the photography in the concept. Each scene is
/// drawn with primitives so the app ships without image assets while keeping
/// the same dark, textured feel behind the hero copy.
enum HeroScene { shower, faucet, bottles, shelf, probe }

extension HeroSceneStyle on HeroScene {
  LinearGradient get gradient => switch (this) {
    HeroScene.shower => const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF32433F), Color(0xFF1C2926)],
    ),
    HeroScene.faucet => const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF3B4A48), Color(0xFF1B2523)],
    ),
    HeroScene.bottles => const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF48524F), Color(0xFF222B2C)],
    ),
    HeroScene.shelf => const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF6E736B), Color(0xFF39413F)],
    ),
    HeroScene.probe => const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFA9B2B4), Color(0xFF6F7A7D)],
    ),
  };
}

class HeroScenePainter extends CustomPainter {
  const HeroScenePainter(this.scene);

  final HeroScene scene;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    switch (scene) {
      case HeroScene.shower:
        _shower(canvas, size);
      case HeroScene.faucet:
        _faucet(canvas, size);
      case HeroScene.bottles:
        _bottles(canvas, size);
      case HeroScene.shelf:
        _shelf(canvas, size);
      case HeroScene.probe:
        _probe(canvas, size);
    }
  }

  // --- scenes -------------------------------------------------------------

  void _shower(Canvas canvas, Size size) {
    _tiles(canvas, size, columns: 5, rows: 4);

    final rng = math.Random(11);
    final streak = Paint()..strokeCap = StrokeCap.round;
    for (var i = 0; i < 90; i++) {
      final x = size.width * (0.24 + rng.nextDouble() * 0.5);
      final top = size.height * rng.nextDouble() * 0.85;
      final length = size.height * (0.05 + rng.nextDouble() * 0.16);
      streak
        ..color = Colors.white.withValues(alpha: 0.06 + rng.nextDouble() * 0.16)
        ..strokeWidth = 0.8 + rng.nextDouble() * 1.4;
      canvas.drawLine(Offset(x, top), Offset(x, top + length), streak);
    }

    _plant(canvas, size, center: Offset(size.width * 0.84, size.height * 0.72));
  }

  void _faucet(Canvas canvas, Size size) {
    _tiles(canvas, size, columns: 4, rows: 3);

    final cx = size.width * 0.5;
    final metal = Paint()
      ..color = const Color(0xFF14191A).withValues(alpha: 0.85);

    // Spout dropping in from the top of the frame.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          cx - size.width * 0.16,
          -4,
          size.width * 0.11,
          size.height * 0.2,
        ),
        const Radius.circular(4),
      ),
      metal,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          cx - size.width * 0.16,
          size.height * 0.14,
          size.width * 0.22,
          size.height * 0.07,
        ),
        const Radius.circular(6),
      ),
      metal,
    );

    // Falling stream.
    final streamTop = size.height * 0.2;
    final stream = Path()
      ..moveTo(cx - 5, streamTop)
      ..lineTo(cx + 5, streamTop)
      ..lineTo(cx + 9, size.height * 0.78)
      ..lineTo(cx - 9, size.height * 0.78)
      ..close();
    canvas.drawPath(
      stream,
      Paint()..color = Colors.white.withValues(alpha: 0.24),
    );
    canvas.drawPath(
      stream,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // Glass catching it.
    final glass = RRect.fromLTRBAndCorners(
      cx - size.width * 0.1,
      size.height * 0.56,
      cx + size.width * 0.1,
      size.height * 0.96,
      bottomLeft: const Radius.circular(10),
      bottomRight: const Radius.circular(10),
    );
    canvas.drawRRect(
      glass,
      Paint()..color = Colors.white.withValues(alpha: 0.13),
    );
    canvas.drawRRect(
      glass,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
  }

  void _bottles(Canvas canvas, Size size) {
    _lightSweep(canvas, size);

    final baseY = size.height * 0.82;
    final width = size.width * 0.085;
    for (var i = 0; i < 3; i++) {
      final x = size.width * (0.14 + i * 0.12);
      final height = size.height * (0.4 + (i == 1 ? 0.06 : 0));
      final body = Paint()
        ..color = const Color(0xFF10181A).withValues(alpha: 0.55 + i * 0.08);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, baseY - height, width, height),
          const Radius.circular(7),
        ),
        body,
      );
      // Pump neck and arm.
      final neckX = x + width * 0.42;
      canvas.drawRect(
        Rect.fromLTWH(
          neckX,
          baseY - height - size.height * 0.1,
          width * 0.18,
          size.height * 0.1,
        ),
        body,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            neckX - width * 0.34,
            baseY - height - size.height * 0.12,
            width * 0.6,
            size.height * 0.035,
          ),
          const Radius.circular(4),
        ),
        body,
      );
    }

    // Folded towel on the right.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.6,
          baseY - size.height * 0.1,
          size.width * 0.28,
          size.height * 0.1,
        ),
        const Radius.circular(8),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.08),
    );
  }

  void _shelf(Canvas canvas, Size size) {
    _lightSweep(canvas, size);
    final dark = Paint()
      ..color = const Color(0xFF232B2A).withValues(alpha: 0.6);

    // Tall bottle, left.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.08,
          size.height * 0.18,
          size.width * 0.12,
          size.height * 0.72,
        ),
        const Radius.circular(9),
      ),
      dark,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.115,
        size.height * 0.06,
        size.width * 0.05,
        size.height * 0.14,
      ),
      dark,
    );

    // Dropper bottle, centre.
    final dropperX = size.width * 0.58;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          dropperX,
          size.height * 0.42,
          size.width * 0.1,
          size.height * 0.38,
        ),
        const Radius.circular(7),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.2),
    );
    canvas.drawRect(
      Rect.fromLTWH(
        dropperX + size.width * 0.036,
        size.height * 0.18,
        size.width * 0.028,
        size.height * 0.26,
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.28),
    );
    canvas.drawCircle(
      Offset(dropperX + size.width * 0.05, size.height * 0.16),
      size.width * 0.028,
      Paint()..color = const Color(0xFF3A4442).withValues(alpha: 0.8),
    );

    // Tube, right, slightly tipped.
    canvas.save();
    canvas.translate(size.width * 0.86, size.height * 0.34);
    canvas.rotate(0.22);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width * 0.11, size.height * 0.6),
        const Radius.circular(8),
      ),
      dark,
    );
    canvas.restore();
  }

  void _probe(Canvas canvas, Size size) {
    // Backsplash line and counter.
    final line = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..strokeWidth = 1.2;
    canvas.drawLine(
      Offset(0, size.height * 0.62),
      Offset(size.width, size.height * 0.62),
      line,
    );

    final shadow = Paint()
      ..color = const Color(0xFF3F4A4D).withValues(alpha: 0.35);

    // Faucet silhouette on the left.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.1,
          size.height * 0.3,
          size.width * 0.05,
          size.height * 0.34,
        ),
        const Radius.circular(4),
      ),
      shadow,
    );

    // Cup and glass on the counter.
    canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        size.width * 0.22,
        size.height * 0.46,
        size.width * 0.36,
        size.height * 0.72,
        bottomLeft: const Radius.circular(8),
        bottomRight: const Radius.circular(8),
      ),
      shadow,
    );
    final glass = RRect.fromLTRBAndCorners(
      size.width * 0.42,
      size.height * 0.5,
      size.width * 0.58,
      size.height * 0.8,
      bottomLeft: const Radius.circular(9),
      bottomRight: const Radius.circular(9),
    );
    canvas.drawRRect(
      glass,
      Paint()..color = Colors.white.withValues(alpha: 0.28),
    );

    // The S1 probe dipped into the glass.
    canvas.save();
    canvas.translate(size.width * 0.52, size.height * 0.08);
    canvas.rotate(0.12);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width * 0.062, size.height * 0.46),
        const Radius.circular(12),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.95),
    );
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.026,
        size.height * 0.44,
        size.width * 0.012,
        size.height * 0.22,
      ),
      Paint()..color = const Color(0xFF3A4548).withValues(alpha: 0.8),
    );
    canvas.restore();
  }

  // --- helpers ------------------------------------------------------------

  void _tiles(
    Canvas canvas,
    Size size, {
    required int columns,
    required int rows,
  }) {
    final grout = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 1;
    for (var c = 1; c < columns; c++) {
      final x = size.width * c / columns;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grout);
    }
    for (var r = 1; r < rows; r++) {
      final y = size.height * r / rows;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grout);
    }
  }

  void _lightSweep(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.16),
            Colors.white.withValues(alpha: 0.0),
          ],
        ).createShader(rect),
    );
  }

  void _plant(Canvas canvas, Size size, {required Offset center}) {
    final pot = Paint()..color = Colors.white.withValues(alpha: 0.16);
    final potWidth = size.width * 0.11;
    canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        center.dx - potWidth / 2,
        center.dy,
        center.dx + potWidth / 2,
        center.dy + size.height * 0.2,
        bottomLeft: const Radius.circular(8),
        bottomRight: const Radius.circular(8),
      ),
      pot,
    );
    final leaf = Paint()
      ..color = const Color(0xFF8FBFA4).withValues(alpha: 0.5);
    for (var i = -1; i <= 1; i++) {
      canvas.save();
      canvas.translate(center.dx, center.dy - size.height * 0.02);
      canvas.rotate(i * 0.55);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(0, -size.height * 0.09),
          width: size.width * 0.05,
          height: size.height * 0.2,
        ),
        leaf,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant HeroScenePainter oldDelegate) =>
      oldDelegate.scene != scene;
}
