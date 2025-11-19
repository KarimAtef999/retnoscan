import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontFamily: 'BBH_Sans_Bogle',
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontFamily: 'BBH_Sans_Bogle',
    fontSize: 16,
    color: AppColors.textPrimary,
  );

  static final TextStyle subtitle = TextStyle(
    fontFamily: 'BBH_Sans_Bogle',
    fontSize: 14,
    color: AppColors.secondary,
  );
}
