import 'package:material_ui/material_ui.dart';

import 'palette.dart';
import 'typography.dart';

/// Builds light and dark Material 3 themes from the chosen color theme (spec §9.3).
abstract final class AppTheme {
  static const double radius = 18;

  /// Light color scheme for a color theme. Its `primary` is also the swatch
  /// shown in Settings.
  static ColorScheme lightScheme(SeedPreset seed) {
    var scheme = ColorScheme.fromSeed(
      seedColor: seed.color,
      dynamicSchemeVariant: seed.variant,
    );
    if (seed.exactPrimary) {
      // Use the picked color itself for buttons and highlights.
      scheme = scheme.copyWith(primary: seed.color, onPrimary: Colors.white);
    }
    return scheme.copyWith(
      surface: BrandColors.cream,
      surfaceContainerLowest: BrandColors.paper,
      surfaceContainerLow: BrandColors.paper,
      onSurface: BrandColors.espresso,
    );
  }

  /// [languageCode] picks the Noto fallback font for scripts like Arabic,
  /// Devanagari or CJK (see [scriptFallbackFamily]).
  static ThemeData light(
    SeedPreset seed,
    AppFont font, [
    String? languageCode,
  ]) => _build(lightScheme(seed), font, languageCode);

  static ThemeData dark(SeedPreset seed, AppFont font, [String? languageCode]) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: seed.color,
          dynamicSchemeVariant: seed.variant,
          brightness: Brightness.dark,
        ).copyWith(
          surface: BrandColors.darkBackground,
          surfaceContainerLow: BrandColors.darkSurface,
          surfaceContainer: BrandColors.darkSurface,
          surfaceContainerHigh: BrandColors.darkSurfaceHigh,
          onSurface: BrandColors.cream,
        );
    return _build(scheme, font, languageCode);
  }

  static ThemeData _build(
    ColorScheme scheme,
    AppFont font,
    String? languageCode,
  ) {
    final base = ThemeData(colorScheme: scheme, useMaterial3: true);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );
    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      textTheme: buildTextTheme(base.textTheme, font, languageCode),
      cardTheme: CardThemeData(
        shape: shape,
        elevation: 1,
        margin: EdgeInsets.zero,
      ),
      dialogTheme: DialogThemeData(shape: shape),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        centerTitle: false,
        scrolledUnderElevation: 1,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radius + 6)),
        ),
      ),
    );
  }
}
