import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Body font choices offered in Settings (spec §8.7). Lora is the default.
enum AppFont { lora, nunito, atkinsonHyperlegible, merriweather }

/// Set to false in tests so no fonts are downloaded.
bool useGoogleFonts = true;

/// Noto family for languages whose script the app fonts (Lora, Nunito,
/// Atkinson Hyperlegible, Merriweather) don't fully cover (spec §11). Only the
/// family for the current language is loaded, so nobody downloads CJK fonts
/// they don't need.
String? scriptFallbackFamily(String? languageCode) {
  if (!useGoogleFonts) return null;
  return switch (languageCode) {
    'ar' || 'ur' || 'pa' => GoogleFonts.notoNaskhArabic().fontFamily,
    'bn' => GoogleFonts.notoSansBengali().fontFamily,
    'hi' => GoogleFonts.notoSansDevanagari().fontFamily,
    'ml' => GoogleFonts.notoSansMalayalam().fontFamily,
    'ta' => GoogleFonts.notoSansTamil().fontFamily,
    'zh' => GoogleFonts.notoSansSc().fontFamily,
    'ja' => GoogleFonts.notoSansJp().fontFamily,
    'ko' => GoogleFonts.notoSansKr().fontFamily,
    // Atkinson Hyperlegible has no Cyrillic or Vietnamese letters.
    'ru' || 'vi' => GoogleFonts.notoSans().fontFamily,
    _ => null,
  };
}

/// Builds the text theme: serif headings (Lora) + the selected body font,
/// plus the Noto fallback for [languageCode]'s script.
TextTheme buildTextTheme(TextTheme base, AppFont font, [String? languageCode]) {
  final theme = _buildTextTheme(base, font);
  final fallback = scriptFallbackFamily(languageCode);
  return fallback == null ? theme : theme.apply(fontFamilyFallback: [fallback]);
}

TextTheme _buildTextTheme(TextTheme base, AppFont font) {
  if (!useGoogleFonts) return base;
  final body = switch (font) {
    AppFont.lora => GoogleFonts.loraTextTheme(base),
    AppFont.nunito => GoogleFonts.nunitoTextTheme(base),
    AppFont.atkinsonHyperlegible => GoogleFonts.atkinsonHyperlegibleTextTheme(
      base,
    ),
    AppFont.merriweather => GoogleFonts.merriweatherTextTheme(base),
  };
  TextStyle? serif(TextStyle? s) =>
      s == null ? null : GoogleFonts.lora(textStyle: s);
  return body.copyWith(
    displayLarge: serif(body.displayLarge),
    displayMedium: serif(body.displayMedium),
    displaySmall: serif(body.displaySmall),
    headlineLarge: serif(body.headlineLarge),
    headlineMedium: serif(body.headlineMedium),
    headlineSmall: serif(body.headlineSmall),
    titleLarge: serif(body.titleLarge),
  );
}

/// Name of [font] as shown in Settings (proper names, not translated).
String fontLabel(AppFont font) => switch (font) {
  AppFont.lora => 'Lora',
  AppFont.nunito => 'Nunito',
  AppFont.atkinsonHyperlegible => 'Atkinson Hyperlegible',
  AppFont.merriweather => 'Merriweather',
};

/// [base] drawn in [font], so each choice in Settings shows itself.
TextStyle? fontPreview(AppFont font, TextStyle? base) {
  if (!useGoogleFonts || base == null) return base;
  return switch (font) {
    AppFont.lora => GoogleFonts.lora(textStyle: base),
    AppFont.nunito => GoogleFonts.nunito(textStyle: base),
    AppFont.atkinsonHyperlegible => GoogleFonts.atkinsonHyperlegible(
      textStyle: base,
    ),
    AppFont.merriweather => GoogleFonts.merriweather(textStyle: base),
  };
}
