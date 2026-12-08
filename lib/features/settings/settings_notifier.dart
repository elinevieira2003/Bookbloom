import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/palette.dart';
import '../../core/theme/typography.dart';

/// Overridden in main() with the loaded instance.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override in main()'),
);

@immutable
class AppSettings {
  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.locale,
    this.seed = SeedPreset.device,
    this.font = AppFont.lora,
  });

  final ThemeMode themeMode;

  /// null = follow the device language (falls back to English).
  final Locale? locale;
  final SeedPreset seed;
  final AppFont font;

  AppSettings copyWith({
    ThemeMode? themeMode,
    Locale? Function()? locale,
    SeedPreset? seed,
    AppFont? font,
  }) => AppSettings(
    themeMode: themeMode ?? this.themeMode,
    locale: locale != null ? locale() : this.locale,
    seed: seed ?? this.seed,
    font: font ?? this.font,
  );
}

/// App settings, applied immediately and saved on the device.
class SettingsNotifier extends Notifier<AppSettings> {
  static const _kTheme = 'settings.themeMode';
  static const _kLocale = 'settings.locale';
  static const _kSeed = 'settings.seed';
  static const _kFont = 'settings.font';

  SharedPreferences get _prefs => ref.read(sharedPreferencesProvider);

  @override
  AppSettings build() {
    T byName<T extends Enum>(List<T> values, String? name, T fallback) =>
        values.where((v) => v.name == name).firstOrNull ?? fallback;
    final localeTag = _prefs.getString(_kLocale);
    return AppSettings(
      themeMode: byName(
        ThemeMode.values,
        _prefs.getString(_kTheme),
        ThemeMode.system,
      ),
      locale: localeTag == null ? null : Locale(localeTag),
      seed: byName(
        SeedPreset.values,
        _prefs.getString(_kSeed),
        SeedPreset.device,
      ),
      font: byName(AppFont.values, _prefs.getString(_kFont), AppFont.lora),
    );
  }

  void setThemeMode(ThemeMode mode) {
    state = state.copyWith(themeMode: mode);
    _prefs.setString(_kTheme, mode.name);
  }

  void setLocale(Locale? locale) {
    state = state.copyWith(locale: () => locale);
    if (locale == null) {
      _prefs.remove(_kLocale);
    } else {
      _prefs.setString(_kLocale, locale.languageCode);
    }
  }

  void setSeed(SeedPreset seed) {
    state = state.copyWith(seed: seed);
    _prefs.setString(_kSeed, seed.name);
  }

  void setFont(AppFont font) {
    state = state.copyWith(font: font);
    _prefs.setString(_kFont, font.name);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);
