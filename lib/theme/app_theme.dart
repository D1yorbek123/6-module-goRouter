import 'package:flutter/material.dart';

class GlassmorphismColors extends ThemeExtension<GlassmorphismColors> {
  final Color glass;
  final Color glassBorder;
  final Color softSurface;
  final Color softShadow;

  const GlassmorphismColors({
    required this.glass,
    required this.glassBorder,
    required this.softSurface,
    required this.softShadow,
  });

  @override
  GlassmorphismColors copyWith({
    Color? glass,
    Color? glassBorder,
    Color? softSurface,
    Color? softShadow,
  }) {
    return GlassmorphismColors(
      glass: glass ?? this.glass,
      glassBorder: glassBorder ?? this.glassBorder,
      softSurface: softSurface ?? this.softSurface,
      softShadow: softShadow ?? this.softShadow,
    );
  }

  @override
  GlassmorphismColors lerp(
    ThemeExtension<GlassmorphismColors>? other,
    double t,
  ) {
    if (other is! GlassmorphismColors) return this;
    return GlassmorphismColors(
      glass: Color.lerp(glass, other.glass, t) ?? glass,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t) ?? glassBorder,
      softSurface: Color.lerp(softSurface, other.softSurface, t) ?? softSurface,
      softShadow: Color.lerp(softShadow, other.softShadow, t) ?? softShadow,
    );
  }
}

class AppTheme {
  static const Color seedColor = Color(0xFF3D3D9E);
  static const Color backgroundColor = Color(0xFFF8F6FF);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color cardColor = Color(0xFFF5F2FF);
  static const Color accentColor = Color(0xFFFB8B7D);

  static final ColorScheme colorScheme = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: Brightness.light,
    surface: surfaceColor,
    secondary: accentColor,
    onSecondary: Colors.white,
  );

  static final TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 34,
      fontWeight: FontWeight.w900,
      color: colorScheme.primary,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w800,
      color: colorScheme.primary,
    ),
    displaySmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: colorScheme.primary,
    ),
    headlineMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: colorScheme.onSurface,
    ),
    titleLarge: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: colorScheme.onSurface,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: colorScheme.onSurface,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: colorScheme.onSurface,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: colorScheme.onSurface.withValues(alpha: 0.8),
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: colorScheme.onSurface.withValues(alpha: 0.65),
    ),
  );

  static const GlassmorphismColors glassmorphismColors = GlassmorphismColors(
    glass: Color(0xCCFFFFFF),
    glassBorder: Color(0x60FFFFFF),
    softSurface: Color(0xFFF7F3FF),
    softShadow: Color(0x22000000),
  );

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: backgroundColor,
    fontFamily: 'Roboto',
    textTheme: textTheme,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF6F2FF),
      hintStyle: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurface.withValues(alpha: 0.45),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(
          color: colorScheme.primary.withValues(alpha: 0.12),
          width: 1.5,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(
          color: colorScheme.primary.withValues(alpha: 0.12),
          width: 1.5,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: colorScheme.primary, width: 2.0),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: colorScheme.primary, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        foregroundColor: colorScheme.primary,
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: surfaceColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    cardTheme: CardThemeData(
      color: cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      elevation: 0,
      shadowColor: Colors.black12,
    ),
    extensions: const [glassmorphismColors],
  );
}

