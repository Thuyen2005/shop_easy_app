import 'package:flutter/material.dart';

class ThemeService {
  static final ThemeService instance = ThemeService._();
  ThemeService._();

  final ValueNotifier<ThemeMode> themeMode = ValueNotifier(ThemeMode.light);
  final ValueNotifier<double> textScale = ValueNotifier(1.0);
  final ValueNotifier<String> fontSizeLabel = ValueNotifier('Vừa');

  bool get isDarkMode => themeMode.value == ThemeMode.dark;

  void toggleTheme(bool isDark) {
    themeMode.value = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  void setFontSize(String size) {
    fontSizeLabel.value = size;
    switch (size) {
      case 'Nhỏ':
        textScale.value = 0.85;
        break;
      case 'Lớn':
        textScale.value = 1.2;
        break;
      case 'Vừa':
      default:
        textScale.value = 1.0;
        break;
    }
  }
}