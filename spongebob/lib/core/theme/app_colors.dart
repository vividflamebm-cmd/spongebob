import 'package:flutter/material.dart';

/// Palette for TapLine.
///
/// The everyday screens sit on a light, slightly cool surface set; the live
/// capture screen uses the `dark*` set so the sampling read stays readable in a
/// bathroom or kitchen at night.
abstract final class AppColors {
  // Ink
  static const ink = Color(0xFF0F1A1F);
  static const inkSoft = Color(0xFF44585F);
  static const muted = Color(0xFF8B9BA3);
  static const faint = Color(0xFFB7C4CA);

  // Light surfaces
  static const background = Color(0xFFF2F6F7);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceAlt = Color(0xFFEDF3F4);
  static const hairline = Color(0xFFE4EBEE);
  static const track = Color(0xFFDDE7EA);

  // Brand
  static const teal = Color(0xFF39A99B);
  static const tealDeep = Color(0xFF1E8079);
  static const blue = Color(0xFF2E7FC2);
  static const blueDeep = Color(0xFF2668A5);
  static const tealWash = Color(0xFFDCEDEA);
  static const blueWash = Color(0xFFD9E9F6);

  // Status
  static const amber = Color(0xFFD08A2C);
  static const amberWash = Color(0xFFF8EAD6);
  static const danger = Color(0xFFD2544C);
  static const dangerWash = Color(0xFFFAE3E1);
  static const success = Color(0xFF2E9C74);
  static const successWash = Color(0xFFDCEFE4);

  // Dark (capture)
  static const darkBackground = Color(0xFF0B1A1E);
  static const darkSurface = Color(0xFF142930);
  static const darkSurfaceAlt = Color(0xFF1A343C);
  static const darkHairline = Color(0xFF22414A);
  static const darkMuted = Color(0xFF7C979F);
  static const mint = Color(0xFF6FD9C0);
  static const sky = Color(0xFF6FB8F2);

  static const brandGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [teal, blue],
  );

  static const brandGradientDiagonal = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [teal, blue],
  );

  static const mintGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [mint, sky],
  );

  /// Soft drop shadow used by every raised card.
  static const cardShadow = [
    BoxShadow(color: Color(0x0F1C3B44), blurRadius: 18, offset: Offset(0, 6)),
  ];
}
