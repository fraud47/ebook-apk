import 'package:chipper/shared/theme/test_styles.dart';
import 'package:chipper/shared/theme/text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/local/storage_service.dart';
import '../domain/providers/shared_preferences_storage_service_provider.dart';
import '../globals.dart';
import 'app_colors.dart';

final appThemeProvider = NotifierProvider<AppThemeModeNotifier, ThemeMode>(
  AppThemeModeNotifier.new,
);

class AppThemeModeNotifier extends Notifier<ThemeMode> {
  late final StorageService storageService;

  @override
  ThemeMode build() {
    storageService = ref.watch(storageServiceProvider);
    _loadTheme();
    return ThemeMode.light;
  }

  void toggleTheme() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    storageService.set(APP_THEME_STORAGE_KEY, state.name);
  }

  void _loadTheme() async {
    final theme = await storageService.get(APP_THEME_STORAGE_KEY);
    final value = ThemeMode.values.byName(theme is String ? theme : 'light');
    state = value;
  }
}

class AppTheme {
  static InputDecorationTheme underlineInputDecorationTheme() {
    return const InputDecorationTheme(
      border: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.grey, width: 0.5),
      ),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.grey, width: 0.5),
      ),
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: AppColors.primary, width: 1.5),
      ),
      filled: false,
      contentPadding: EdgeInsets.symmetric(vertical: 8),
      labelStyle: TextStyle(color: Colors.grey, fontSize: 14),
      floatingLabelBehavior: FloatingLabelBehavior.always,
    );
  }

  static InputDecorationTheme inputDecorationTheme({required Color fillColor}) {
    return InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(50.0),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(50.0),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(50.0),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      filled: true,
      fillColor: fillColor,
    );
  }

  static OutlinedButtonThemeData outlinedButtonTheme() {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.grey),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50.0),
        ),
      ),
    );
  }

  static ElevatedButtonThemeData elevatedButtonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        textStyle: AppTextStyles.body.copyWith(
          fontFamily: AppTextStyles.fontFamily,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50.0),
        ),
      ),
    );
  }

  static CheckboxThemeData checkboxTheme() {
    return CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),

      checkColor: WidgetStateProperty.all(Colors.white),
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary;
        }
        return null;
      }),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      fontFamily: AppTextStyles.fontFamily,
      primaryColor: AppColors.primary,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.lightGrey,
        error: AppColors.error,
      ),
      // backgroundColor: AppColors.black,
      scaffoldBackgroundColor: AppColors.black,
      textTheme: GoogleFonts.figtreeTextTheme(TextThemes.darkTextTheme),
      primaryTextTheme: GoogleFonts.figtreeTextTheme(
        TextThemes.primaryTextTheme,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: AppColors.black,
        titleTextStyle: AppTextStyles.h2,
      ),
      inputDecorationTheme: inputDecorationTheme(fillColor: Colors.grey[900]!),
      outlinedButtonTheme: outlinedButtonTheme(),
      elevatedButtonTheme: elevatedButtonTheme(),
      checkboxTheme: checkboxTheme(),
    );
  }

  /// Light theme data of the app
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      fontFamily: AppTextStyles.fontFamily,
      primaryColor: AppColors.primary,
      textTheme: GoogleFonts.figtreeTextTheme(TextThemes.textTheme),
      primaryTextTheme: GoogleFonts.figtreeTextTheme(
        TextThemes.primaryTextTheme,
      ),
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: Colors.black54,
        error: AppColors.error,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
        titleTextStyle: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      inputDecorationTheme: underlineInputDecorationTheme(),
      outlinedButtonTheme: outlinedButtonTheme(),
      elevatedButtonTheme: elevatedButtonTheme(),
      checkboxTheme: checkboxTheme(),
    );
  }
}
