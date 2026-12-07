import 'package:flutter/material.dart';

/// Morado de la marca. En widgets usar `Theme.of(context).primaryColor`
/// (o `colorScheme.primary`), no esta constante.
const Color _primary = Color(0xFF9E62B9);

/// Fuentes de la web: Dangrek para títulos, Questrial para el texto.
abstract final class AppFonts {
  static const String title = 'Dangrek';
  static const String body = 'Questrial';
}

final ThemeData _base = ThemeData.dark();

final myTheme = _base.copyWith(
  visualDensity: VisualDensity.adaptivePlatformDensity,
  primaryColor: _primary,
  colorScheme: _base.colorScheme.copyWith(
    primary: _primary,
    onPrimary: Colors.white,
    secondary: _primary,
    onSecondary: Colors.white,
  ),
  // Texto por defecto en Questrial (formularios, snackbars, botones...).
  textTheme: _base.textTheme.apply(fontFamily: AppFonts.body),
  tabBarTheme: const TabBarThemeData(
    indicatorColor: _primary,
    dividerColor: Colors.transparent,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: _primary,
      foregroundColor: Colors.white,
      textStyle: const TextStyle(fontFamily: AppFonts.body, fontSize: 16),
    ),
  ),
  snackBarTheme: const SnackBarThemeData(backgroundColor: Color(0xFF161616)),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Colors.white,
    selectionHandleColor: Colors.deepPurple[300],
  ),
);

/// Colores derivados del tema.
extension AppColors on ThemeData {
  /// Enlaces: morado aclarado para que se lea bien sobre el fondo oscuro.
  Color get linkColor => Color.lerp(primaryColor, Colors.white, 0.35)!;
}
