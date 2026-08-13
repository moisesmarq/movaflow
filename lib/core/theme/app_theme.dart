import 'package:flutter/material.dart';

/// Tema visual do MovaFlow — Material 3, com variante clara e escura.
///
/// Mantido simples de propósito nesta fase: só define as `ColorScheme`
/// a partir de uma cor semente. Customizações mais específicas (tipografia,
/// componentes individuais) entram quando alguma tela precisar de fato.
abstract final class AppTheme {
  static const _seedColor = Colors.deepPurple;

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.light,
    ),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
    ),
  );
}
