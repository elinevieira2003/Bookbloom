import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// Languages that Flutter's built-in Material, Cupertino and Widgets strings
/// don't cover well, mapped to the closest language that they do (spec §11):
///
/// * Javanese (`jv`) has no built-in strings → Indonesian.
/// * Western Panjabi (`pa`, Shahmukhi script) would get the Gurmukhi strings
///   and a left-to-right layout → Urdu, which shares the Arabic script and
///   right-to-left direction.
///
/// Our own [AppLocalizations] are fully translated for both; only buttons
/// like "OK" in system dialogs and date names use the fallback.
const Map<String, String> kFallbackLanguage = {'jv': 'id', 'pa': 'ur'};

/// The language used for Material/Cupertino strings and for `intl` dates
/// and numbers.
String fallbackLanguageCode(String languageCode) =>
    kFallbackLanguage[languageCode] ?? languageCode;

/// Locale name for `intl` (`DateFormat`, `NumberFormat`). `intl` has no data
/// for Javanese, and its Panjabi data is in Gurmukhi script.
String intlLocaleOf(BuildContext context) {
  final locale = Localizations.localeOf(context);
  final fallback = kFallbackLanguage[locale.languageCode];
  return fallback ?? locale.toString();
}

/// Wraps a built-in delegate so it loads the fallback language for the
/// languages in [kFallbackLanguage]. Listed before the built-in delegates,
/// so for those languages these win.
class _FallbackDelegate extends LocalizationsDelegate<dynamic> {
  const _FallbackDelegate(this.inner);

  final LocalizationsDelegate<dynamic> inner;

  @override
  Type get type => inner.type;

  @override
  bool isSupported(Locale locale) =>
      kFallbackLanguage.containsKey(locale.languageCode);

  @override
  Future<dynamic> load(Locale locale) =>
      inner.load(Locale(fallbackLanguageCode(locale.languageCode)));

  @override
  bool shouldReload(covariant _FallbackDelegate old) => false;
}

/// All delegates for [MaterialApp.localizationsDelegates]: our strings,
/// the fallbacks, then Flutter's built-in Material/Cupertino/Widgets strings.
final List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  for (final d in GlobalMaterialLocalizations.delegates) _FallbackDelegate(d),
  ...GlobalMaterialLocalizations.delegates,
];
