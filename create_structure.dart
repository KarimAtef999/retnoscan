import 'dart:io';

void main() {
  print('🚀 Creating simple clean structure for RetnoScan...\n');

  final directories = [
    // --- Core ---
    'lib/core/constants',
    'lib/core/theme',
    'lib/core/services',
    'lib/core/utils',

    // --- Data ---
    'lib/data/models',
    'lib/data/repositories',

    // --- Presentation ---
    'lib/presentation/screens',
    'lib/presentation/widgets',

    // --- Providers ---
    'lib/providers',
  ];

  for (final dir in directories) {
    Directory(dir).createSync(recursive: true);
    print('✅ Created: $dir');
  }

  // --- Create basic files ---
  final files = {
    'lib/core/constants/app_colors.dart': '''
import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF3B82F6);
  static const secondary = Color(0xFF06B6D4);
  static const background = Color(0xFFF5F5F5);
  static const textPrimary = Color(0xFF1E293B);
}
''',
    'lib/core/constants/app_text_styles.dart': '''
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
}
''',
    'lib/core/constants/app_assets.dart': '''
class AppAssets {
  static const logo = 'assets/images/logo.png';
  static const splash = 'assets/animations/splash.json';
}
''',
    'lib/core/theme/app_theme.dart': '''
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    textTheme: const TextTheme(
      bodyMedium: AppTextStyles.body,
      titleLarge: AppTextStyles.heading,
    ),
  );
}
''',
    'lib/presentation/screens/splash_screen.dart': '''
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: const Center(
        child: Text(
          'RetnoScan',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
''',
    'lib/presentation/widgets/custom_button.dart': '''
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const CustomButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
      ),
      onPressed: onPressed,
      child: Text(text, style: AppTextStyles.body.copyWith(color: Colors.white)),
    );
  }
}
'''
  };

  for (final entry in files.entries) {
    final file = File(entry.key);
    file.createSync(recursive: true);
    file.writeAsStringSync(entry.value);
    print('📄 Created file: ${entry.key}');
  }

  print('\n🎯 Simple Clean Structure created successfully!');
}
