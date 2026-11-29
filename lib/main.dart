import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'services/theme_service.dart';
import 'services/language_service.dart';
import 'constants/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguageService.instance.currentLanguage,
      builder: (context, currentLang, _) {
        return ValueListenableBuilder<ThemeMode>(
          valueListenable: ThemeService.instance.themeMode,
          builder: (context, currentMode, _) {
            return ValueListenableBuilder<double>(
              valueListenable: ThemeService.instance.textScale,
              builder: (context, currentScale, _) {
                return MaterialApp(
                  debugShowCheckedModeBanner: false,
                  title: 'ShopEasy UI',
                  themeMode: currentMode,
                  builder: (context, child) {
                    return MediaQuery(
                      data: MediaQuery.of(context).copyWith(
                        textScaler: TextScaler.linear(currentScale),
                      ),
                      child: child!,
                    );
                  },
                  theme: ThemeData(
                    brightness: Brightness.light,
                    colorScheme: ColorScheme.fromSeed(
                      seedColor: AppColors.primary,
                      brightness: Brightness.light,
                    ),
                    scaffoldBackgroundColor: AppColors.backgroundLight,
                    appBarTheme: const AppBarTheme(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                    ),
                    useMaterial3: true,
                  ),
                  darkTheme: ThemeData(
                    brightness: Brightness.dark,
                    colorScheme: ColorScheme.fromSeed(
                      seedColor: AppColors.primary,
                      brightness: Brightness.dark,
                    ),
                    scaffoldBackgroundColor: AppColors.backgroundDark,
                    cardTheme: const CardThemeData(
                      color: AppColors.cardDark,
                    ),
                    appBarTheme: const AppBarTheme(
                      backgroundColor: AppColors.primaryDark,
                      foregroundColor: Colors.white,
                      elevation: 0,
                    ),
                    useMaterial3: true,
                  ),
                  home: const LoginScreen(),
                );
              },
            );
          },
        );
      },
    );
  }
}
