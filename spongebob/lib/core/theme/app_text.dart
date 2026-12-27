import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Type ramp. Headlines are tight and heavy; section labels are small, bold and
/// widely tracked uppercase, which is what gives the concept its instrument feel.
abstract final class AppText {
  static const display = TextStyle(
    fontSize: 34,
    height: 1.05,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.1,
    color: AppColors.ink,
  );

  static const title = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: AppColors.ink,
  );

  static const cardTitle = TextStyle(
    fontSize: 15.5,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    color: AppColors.ink,
  );

  static const body = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.inkSoft,
  );

  static const sub = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
    height: 1.25,
  );

  /// Tracked uppercase caption used for section headers and tile labels.
  static const label = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.1,
    color: AppColors.muted,
  );

  static const action = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.violetDeep,
  );

  static const metric = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.7,
    color: AppColors.ink,
  );

  static const number = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.2,
    color: AppColors.ink,
  );

  static const unit = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.muted,
  );
}
