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
    this.seed = SeedPreset.brown,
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

/// App settings, applied immediately and saved on the device. They also
/// follow the account: see `settings_sync.dart` (the newest copy wins).
class SettingsNotifier extends Notifier<AppSettings> {
  static const _kTheme = 'settings.themeMode';
  static const _kLocale = 'settings.locale';
  static const _kSeed = 'settings.seed';
  static const _kFont = 'settings.font';
  static const _kChangedAt = 'settings.changedAt';

  SharedPreferences get _prefs => ref.read(sharedPreferencesProvider);

  /// Called after every change the person makes (set by the sync).
  void Function(AppSettings settings, DateTime changedAt)? onChanged;

  /// When the person last changed a setting on this device (null = never).
  DateTime? get changedAt {
    final ms = _prefs.getInt(_kChangedAt);
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  @override
  AppSettings build() => fromMap({
    'themeMode': _prefs.getString(_kTheme),
    'locale': _prefs.getString(_kLocale),
    'seed': _prefs.getString(_kSeed),
    'font': _prefs.getString(_kFont),
  });

  static AppSettings fromMap(Map<String, Object?> map) {
    T byName<T extends Enum>(List<T> values, Object? name, T fallback) =>
        values.where((v) => v.name == name).firstOrNull ?? fallback;
    final localeTag = map['locale'];
    return AppSettings(
      themeMode: byName(ThemeMode.values, map['themeMode'], ThemeMode.system),
      locale: localeTag is String && localeTag.isNotEmpty
          ? Locale(localeTag)
          : null,
      seed: byName(SeedPreset.values, map['seed'], SeedPreset.brown),
      font: byName(AppFont.values, map['font'], AppFont.lora),
    );
  }

  static Map<String, Object?> toMap(AppSettings s) => {
    'themeMode': s.themeMode.name,
    'locale': s.locale?.languageCode,
    'seed': s.seed.name,
    'font': s.font.name,
  };

  void _save(AppSettings next, {DateTime? changedAt, bool notify = true}) {
    state = next;
    void put(String key, String? value) =>
        value == null ? _prefs.remove(key) : _prefs.setString(key, value);
    final map = toMap(next);
    put(_kTheme, map['themeMode'] as String?);
    put(_kLocale, map['locale'] as String?);
    put(_kSeed, map['seed'] as String?);
    put(_kFont, map['font'] as String?);
    final at = changedAt ?? DateTime.now();
    _prefs.setInt(_kChangedAt, at.millisecondsSinceEpoch);
    if (notify) onChanged?.call(next, at);
  }

  /// Settings saved on the account, newer than this device's.
  void applyFromAccount(AppSettings settings, DateTime changedAt) =>
      _save(settings, changedAt: changedAt, notify: false);

  void setThemeMode(ThemeMode mode) => _save(state.copyWith(themeMode: mode));

  void setLocale(Locale? locale) => _save(state.copyWith(locale: () => locale));

  void setSeed(SeedPreset seed) => _save(state.copyWith(seed: seed));

  void setFont(AppFont font) => _save(state.copyWith(font: font));
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);
