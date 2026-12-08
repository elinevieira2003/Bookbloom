import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';

/// Metadata for one app language (spec §11).
class AppLanguage {
  const AppLanguage(
    this.locale,
    this.flagCountry,
    this.nativeName, {
    this.isRtl = false,
  });

  final Locale locale;

  /// ISO country code for the flag picker (Phase 1, `country_flags`).
  final String flagCountry;
  final String nativeName;
  final bool isRtl;
}

/// All 23 languages the app will support. Only those with an ARB file
/// (see [AppLocalizations.supportedLocales]) are offered for now;
/// the rest are added in Phase 7.
const List<AppLanguage> kAllLanguages = [
  AppLanguage(Locale('ar'), 'SA', 'العربية', isRtl: true),
  AppLanguage(Locale('bn'), 'BD', 'বাংলা'),
  AppLanguage(
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    'CN',
    '中文（简体）',
  ),
  AppLanguage(Locale('de'), 'DE', 'Deutsch'),
  AppLanguage(Locale('en'), 'US', 'English'),
  AppLanguage(Locale('fil'), 'PH', 'Filipino'),
  AppLanguage(Locale('fr'), 'FR', 'Français'),
  AppLanguage(Locale('hi'), 'IN', 'हिन्दी'),
  AppLanguage(Locale('id'), 'ID', 'Bahasa Indonesia'),
  AppLanguage(Locale('it'), 'IT', 'Italiano'),
  AppLanguage(Locale('jv'), 'ID', 'Basa Jawa'),
  AppLanguage(Locale('ja'), 'JP', '日本語'),
  AppLanguage(Locale('ko'), 'KR', '한국어'),
  AppLanguage(Locale('ml'), 'IN', 'മലയാളം'),
  AppLanguage(
    Locale.fromSubtags(languageCode: 'pa', scriptCode: 'Arab'),
    'PK',
    'پنجابی',
    isRtl: true,
  ),
  AppLanguage(Locale('pl'), 'PL', 'Polski'),
  AppLanguage(Locale('pt'), 'BR', 'Português'),
  AppLanguage(Locale('ru'), 'RU', 'Русский'),
  AppLanguage(Locale('es'), 'ES', 'Español'),
  AppLanguage(Locale('ta'), 'IN', 'தமிழ்'),
  AppLanguage(Locale('tr'), 'TR', 'Türkçe'),
  AppLanguage(Locale('ur'), 'PK', 'اردو', isRtl: true),
  AppLanguage(Locale('vi'), 'VN', 'Tiếng Việt'),
];

/// Languages that currently have translations.
List<AppLanguage> get availableLanguages => kAllLanguages
    .where(
      (l) => AppLocalizations.supportedLocales.any(
        (s) => s.languageCode == l.locale.languageCode,
      ),
    )
    .toList();
