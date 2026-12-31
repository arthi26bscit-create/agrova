import 'package:material_ui/material_ui.dart';

class AppTheme {
  // Core natural farming palette: Green, White, and Brown
  static const Color leafGreen = Color(0xFF2F6B3B);
  static const Color sageContainer = Color(0xFFE6F2E8);
  static const Color forestText = Color(0xFF1A241C);
  static const Color mutedText = Color(0xFF4C594E);

  static const Color soilBrown = Color(0xFF6D4C32);
  static const Color warmBarkContainer = Color(0xFFF2E9E1);
  static const Color espressoText = Color(0xFF3A2616);

  static const Color cleanWhite = Color(0xFFFFFFFF);
  static const Color softWhite = Color(0xFFFAFBF9);
  static const Color borderTint = Color(0xFFD8DFD9);

  // Dark mode equivalents
  static const Color darkBg = Color(0xFF121814);
  static const Color darkCard = Color(0xFF1B241E);
  static const Color darkGreen = Color(0xFF8BD496);
  static const Color darkBrown = Color(0xFFD2B093);

  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: leafGreen,
      onPrimary: cleanWhite,
      primaryContainer: sageContainer,
      onPrimaryContainer: Color(0xFF16381D),
      secondary: soilBrown,
      onSecondary: cleanWhite,
      secondaryContainer: warmBarkContainer,
      onSecondaryContainer: espressoText,
      tertiary: Color(0xFF4A7C59),
      onTertiary: cleanWhite,
      error: Color(0xFFB3261E),
      onError: cleanWhite,
      surface: cleanWhite,
      onSurface: forestText,
      onSurfaceVariant: mutedText,
      outline: Color(0xFF7B877D),
      outlineVariant: borderTint,
      surfaceContainerHighest: Color(0xFFEEF2EE),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: softWhite,
      textTheme: const TextTheme(
        headlineSmall: TextStyle(color: forestText, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: forestText, fontWeight: FontWeight.bold),
        titleMedium: TextStyle(color: forestText, fontWeight: FontWeight.w600),
        titleSmall: TextStyle(color: forestText, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: forestText, height: 1.45),
        bodyMedium: TextStyle(color: forestText, height: 1.45),
        bodySmall: TextStyle(color: mutedText, height: 1.4),
        labelLarge: TextStyle(color: forestText, fontWeight: FontWeight.w600),
        labelMedium: TextStyle(color: mutedText, fontWeight: FontWeight.w500),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: cleanWhite,
        foregroundColor: forestText,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: cleanWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: borderTint),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: leafGreen,
          foregroundColor: cleanWhite,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cleanWhite,
        indicatorColor: sageContainer,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: leafGreen);
          }
          return const IconThemeData(color: soilBrown);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: leafGreen,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            );
          }
          return const TextStyle(
            color: soilBrown,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          );
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: cleanWhite,
        selectedColor: sageContainer,
        side: const BorderSide(color: borderTint),
        labelStyle: const TextStyle(color: forestText, fontWeight: FontWeight.w500),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: darkGreen,
      onPrimary: Color(0xFF0E2A14),
      primaryContainer: Color(0xFF23492A),
      onPrimaryContainer: Color(0xFFD5EED9),
      secondary: darkBrown,
      onSecondary: Color(0xFF332112),
      secondaryContainer: Color(0xFF4A3422),
      onSecondaryContainer: Color(0xFFF3E4D7),
      tertiary: Color(0xFF9AC5A3),
      onTertiary: Color(0xFF102A16),
      error: Color(0xFFF2B8B5),
      onError: Color(0xFF601410),
      surface: darkBg,
      onSurface: Color(0xFFF2F5F2),
      onSurfaceVariant: Color(0xFFC2CCC3),
      outline: Color(0xFF8C978E),
      outlineVariant: Color(0xFF2E3B31),
      surfaceContainerHighest: Color(0xFF243027),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: darkBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBg,
        foregroundColor: Color(0xFFF2F5F2),
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: darkCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFF2E3B31)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkCard,
        indicatorColor: const Color(0xFF23492A),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: darkGreen);
          }
          return const IconThemeData(color: darkBrown);
        }),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
