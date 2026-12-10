import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';

/// Metadata for one app language (spec §11).
class AppLanguage {
  const AppLanguage(
    this.locale,
    this.flagCountry,
    this.nativeName,
    this.englishName, {
    this.isRtl = false,
  });

  final Locale locale;

  /// ISO country code for the flag (`country_flags`).
  final String flagCountry;
  final String nativeName;

  /// English name, only used to make the language search work in English.
  final String englishName;
  final bool isRtl;
}

/// All 23 languages the app will support. Only those with an ARB file
/// (see [AppLocalizations.supportedLocales]) are offered for now;
/// the rest are added in Phase 7.
const List<AppLanguage> kAllLanguages = [
  AppLanguage(Locale('ar'), 'SA', 'العربية', 'Arabic', isRtl: true),
  AppLanguage(Locale('bn'), 'BD', 'বাংলা', 'Bengali'),
  AppLanguage(
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    'CN',
    '中文（简体）',
    'Chinese (Mandarin)',
  ),
  AppLanguage(Locale('de'), 'DE', 'Deutsch', 'German'),
  AppLanguage(Locale('en'), 'US', 'English', 'English'),
  AppLanguage(Locale('fil'), 'PH', 'Filipino', 'Filipino'),
  AppLanguage(Locale('fr'), 'FR', 'Français', 'French'),
  AppLanguage(Locale('hi'), 'IN', 'हिन्दी', 'Hindi'),
  AppLanguage(Locale('id'), 'ID', 'Bahasa Indonesia', 'Indonesian'),
  AppLanguage(Locale('it'), 'IT', 'Italiano', 'Italian'),
  AppLanguage(Locale('jv'), 'ID', 'Basa Jawa', 'Javanese'),
  AppLanguage(Locale('ja'), 'JP', '日本語', 'Japanese'),
  AppLanguage(Locale('ko'), 'KR', '한국어', 'Korean'),
  AppLanguage(Locale('ml'), 'IN', 'മലയാളം', 'Malayalam'),
  AppLanguage(
    Locale.fromSubtags(languageCode: 'pa', scriptCode: 'Arab'),
    'PK',
    'پنجابی',
    'Punjabi (Western)',
    isRtl: true,
  ),
  AppLanguage(Locale('pl'), 'PL', 'Polski', 'Polish'),
  AppLanguage(Locale('pt'), 'BR', 'Português', 'Portuguese'),
  AppLanguage(Locale('ru'), 'RU', 'Русский', 'Russian'),
  AppLanguage(Locale('es'), 'ES', 'Español', 'Spanish'),
  AppLanguage(Locale('ta'), 'IN', 'தமிழ்', 'Tamil'),
  AppLanguage(Locale('tr'), 'TR', 'Türkçe', 'Turkish'),
  AppLanguage(Locale('ur'), 'PK', 'اردو', 'Urdu', isRtl: true),
  AppLanguage(Locale('vi'), 'VN', 'Tiếng Việt', 'Vietnamese'),
];

/// Languages that currently have translations.
List<AppLanguage> get availableLanguages => kAllLanguages
    .where(
      (l) => AppLocalizations.supportedLocales.any(
        (s) => s.languageCode == l.locale.languageCode,
      ),
    )
    .toList();

/// The language matching [locale], or English.
AppLanguage languageFor(Locale locale) =>
    kAllLanguages
        .where((l) => l.locale.languageCode == locale.languageCode)
        .firstOrNull ??
    kAllLanguages.firstWhere((l) => l.locale.languageCode == 'en');
