import 'package:material_ui/material_ui.dart';

/// Brand palette extracted from docs/design-references (spec §9.1).
abstract final class BrandColors {
  static const cream = Color(0xFFF3E6D3);
  static const parchment = Color(0xFFF1D0A5);
  static const paper = Color(0xFFFEF3DD);
  static const terracotta = Color(0xFFC86734);
  static const rust = Color(0xFF8D4A29);
  static const espresso = Color(0xFF592B14);
  static const mocha = Color(0xFF935D4B);
  static const dustyRose = Color(0xFFD8B4A4);
  static const taupe = Color(0xFFAD937C);
  static const mustard = Color(0xFFD4A362);
  static const olive = Color(0xFF5E6B45);
  static const sage = Color(0xFF9AA594);
  static const inkBlue = Color(0xFF2F3A4A);

  /// Warm dark-mode surfaces (never pure black, spec §9.3).
  static const darkBackground = Color(0xFF24150D);
  static const darkSurface = Color(0xFF2E1C12);
  static const darkSurfaceHigh = Color(0xFF3A2418);

  /// Colors used for generated book spines (spec §9.2).
  static const spinePalette = <Color>[
    terracotta,
    rust,
    espresso,
    mocha,
    dustyRose,
    mustard,
    olive,
    sage,
    inkBlue,
    taupe,
  ];
}

/// Theme seed presets offered in Settings (spec §8.7).
/// `device` means: use the platform's dynamic color, else terracotta.
enum SeedPreset {
  device(null),
  terracotta(BrandColors.terracotta),
  olive(BrandColors.olive),
  mustard(BrandColors.mustard),
  dustyRose(BrandColors.dustyRose),
  inkBlue(BrandColors.inkBlue);

  const SeedPreset(this.color);
  final Color? color;
}
