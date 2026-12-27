import 'package:flutter/material.dart';

/// Palette for TapLine.
///
/// The everyday screens sit on a light, slightly cool surface set; the live
/// capture screen uses the `dark*` set so the sampling read stays readable in a
/// bathroom or kitchen at night.
abstract final class AppColors {
  // Ink
  static const ink = Color(0xFF142441);
  static const inkSoft = Color(0xFF475374);
  static const muted = Color(0xFF606887);
  static const faint = Color(0xFF8784AB);

  // Light surfaces
  static const background = Color(0xFFF2EFFF);
  static const surface = background;
  static const surfaceAlt = Color(0xFFE9E5FA);
  static const hairline = Color(0xFFDAD6EF);
  static const track = Color(0xFFDBD7F1);

  // Brand
  static const violet = Color(0xFF7946E8);
  static const violetDeep = Color(0xFF6437CB);
  static const blue = Color(0xFF535EF5);
  static const blueDeep = Color(0xFF354CC8);
  static const violetWash = Color(0xFFE6DEFF);
  static const blueWash = Color(0xFFDDE6FF);

  // Status
  static const amber = Color(0xFFAE570C);
  static const amberWash = Color(0xFFF8EAD6);
  static const danger = Color(0xFFD2544C);
  static const dangerWash = Color(0xFFFAE3E1);
  static const success = Color(0xFF087869);
  static const successWash = Color(0xFFDCEFE4);

  // Dark (capture)
  static const darkBackground = Color(0xFF1C1933);
  static const darkSurface = Color(0xFF26223F);
  static const darkSurfaceAlt = Color(0xFF342E51);
  static const darkHairline = Color(0xFF423B64);
  static const darkMuted = Color(0xFFC5BFDD);
  static const mint = Color(0xFFC597FF);
  static const sky = Color(0xFF83C9FF);

  static const brandGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF985FFF), Color(0xFF5830D6)],
  );

  static const brandGradientDiagonal = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF985FFF), Color(0xFF5830D6)],
  );

  static const mintGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [mint, sky],
  );

  /// Soft drop shadow used by every raised card.
  static const cardShadow = [
    BoxShadow(color: Color(0x66B1A6D8), blurRadius: 15, offset: Offset(6, 8)),
    BoxShadow(color: Color(0xEBFFFFFF), blurRadius: 13, offset: Offset(-6, -6)),
  ];
}
