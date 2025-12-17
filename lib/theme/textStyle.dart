import 'package:flutter/material.dart';
import 'colors.dart';
import 'fonts.dart';

class AppTextStyles {
  static final heading = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.red1,
    fontFamily: AppFonts.primary,
  );

  static final subHeading = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.blue4,
    fontFamily: AppFonts.primary,
  );

  static final body = TextStyle(
    fontSize: 16,
    color: AppColors.blue1,
    fontFamily: AppFonts.secondary,
  );

  static final small = TextStyle(
    fontSize: 12,
    color: AppColors.blue2,
    fontFamily: AppFonts.secondary,
  );
}
