import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../features/home/presentation/home_screen.dart';

class NoorvaApp extends StatelessWidget {
  const NoorvaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Noorva',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          surface: AppColors.background,
          primary: AppColors.accent,
          secondary: AppColors.accentSoft,
        ),
        textTheme: ThemeData.dark().textTheme.copyWith(
          headlineLarge: AppTextStyles.title,
          headlineMedium: AppTextStyles.title,
          titleLarge: AppTextStyles.cardTitle,
          titleMedium: AppTextStyles.body,
          bodyLarge: AppTextStyles.body,
          bodyMedium: AppTextStyles.body,
          labelLarge: AppTextStyles.label,
        ),
        fontFamily: 'Google Sans',
      ),
      home: const HomeScreen(),
    );
  }
}
