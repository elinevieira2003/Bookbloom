import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/palette.dart';
import '../../core/theme/typography.dart';
import '../focus/focus_session.dart';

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
    this.textScale = 1.0,
    this.defaultPlant = PlantType.flower,
    this.finishAlert = true,
  });

  /// Smallest and largest text size offered in Settings (spec §8.7).
  static const minTextScale = 0.85;
  static const maxTextScale = 1.4;

  final ThemeMode themeMode;

  /// null = follow the device language (falls back to English).
  final Locale? locale;
  final SeedPreset seed;
  final AppFont font;

  /// Text size on top of the device's own (1.0 = 100%).
  final double textScale;

  /// Plant picked when the Focus timer opens.
  final PlantType defaultPlant;

  /// Vibrate and play a sound when the plant is fully grown.
  final bool finishAlert;

  AppSettings copyWith({
    ThemeMode? themeMode,
    Locale? Function()? locale,
    SeedPreset? seed,
    AppFont? font,
    double? textScale,
    PlantType? defaultPlant,
    bool? finishAlert,
  }) => AppSettings(
    themeMode: themeMode ?? this.themeMode,
    locale: locale != null ? locale() : this.locale,
    seed: seed ?? this.seed,
    font: font ?? this.font,
    textScale: textScale ?? this.textScale,
    defaultPlant: defaultPlant ?? this.defaultPlant,
    finishAlert: finishAlert ?? this.finishAlert,
  );

  /// True when theme mode, color, font and text size are the defaults.
  bool get hasDefaultAppearance =>
      themeMode == ThemeMode.system &&
      seed == SeedPreset.brown &&
      font == AppFont.lora &&
      textScale == 1.0;
}

/// App settings, applied immediately and saved on the device. They also
/// follow the account (see `settings_sync.dart`). Each setting remembers
/// when it was last changed, so the newest choice wins per setting: picking
/// a language on the login page doesn't undo the theme saved on the account.
class SettingsNotifier extends Notifier<AppSettings> {
  /// The settings that are saved, by their key in maps and storage.
  static const fields = [
    'themeMode',
    'locale',
    'seed',
    'font',
    'textScale',
    'defaultPlant',
    'finishAlert',
  ];

  /// The settings that "Reset appearance" puts back.
  static const appearanceFields = ['themeMode', 'seed', 'font', 'textScale'];

  static String _key(String field) => 'settings.$field';
  static String _atKey(String field) => 'settings.at.$field';

  SharedPreferences get _prefs => ref.read(sharedPreferencesProvider);

  /// Called after the person changes [field] (set by the sync).
  void Function(AppSettings settings, String field, DateTime at)? onChanged;

  /// When each setting was last changed on this device (missing = never).
  Map<String, DateTime> get changedAt {
    final legacy = _prefs.getInt('settings.changedAt');
    return {
      for (final f in fields)
        if ((_prefs.getInt(_atKey(f)) ?? legacy) case final ms?)
          f: DateTime.fromMillisecondsSinceEpoch(ms),
    };
  }

  @override
  AppSettings build() =>
      fromMap({for (final f in fields) f: _prefs.getString(_key(f))});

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
      textScale: _parseScale(map['textScale']),
      defaultPlant: byName(
        PlantType.values,
        map['defaultPlant'],
        PlantType.flower,
      ),
      finishAlert: map['finishAlert'] != 'false',
    );
  }

  static double _parseScale(Object? raw) {
    final v = raw is num ? raw.toDouble() : double.tryParse('${raw ?? ''}');
    if (v == null || v.isNaN) return 1.0;
    return v
        .clamp(AppSettings.minTextScale, AppSettings.maxTextScale)
        .toDouble();
  }

  static Map<String, String?> toMap(AppSettings s) => {
    'themeMode': s.themeMode.name,
    'locale': s.locale?.languageCode,
    'seed': s.seed.name,
    'font': s.font.name,
    'textScale': s.textScale.toStringAsFixed(2),
    'defaultPlant': s.defaultPlant.name,
    'finishAlert': '${s.finishAlert}',
  };

  void _store(AppSettings next, Map<String, DateTime> at) {
    state = next;
    final map = toMap(next);
    for (final f in fields) {
      final v = map[f];
      v == null ? _prefs.remove(_key(f)) : _prefs.setString(_key(f), v);
      if (at[f] case final t?) {
        _prefs.setInt(_atKey(f), t.millisecondsSinceEpoch);
      }
    }
  }

  void _change(String field, AppSettings next) {
    final at = DateTime.now();
    _store(next, {field: at});
    onChanged?.call(next, field, at);
  }

  /// Saves the appearance settings of [next] at once (reset and its Undo).
  void _changeAppearance(AppSettings next) {
    final at = DateTime.now();
    _store(next, {for (final f in appearanceFields) f: at});
    for (final f in appearanceFields) {
      onChanged?.call(next, f, at);
    }
  }

  /// Settings merged with the account's copy (no upload).
  void applyMerged(AppSettings settings, Map<String, DateTime> at) =>
      _store(settings, at);

  void setThemeMode(ThemeMode mode) =>
      _change('themeMode', state.copyWith(themeMode: mode));

  void setLocale(Locale? locale) =>
      _change('locale', state.copyWith(locale: () => locale));

  void setSeed(SeedPreset seed) => _change('seed', state.copyWith(seed: seed));

  void setFont(AppFont font) => _change('font', state.copyWith(font: font));

  void setTextScale(double scale) =>
      _change('textScale', state.copyWith(textScale: _parseScale(scale)));

  void setDefaultPlant(PlantType plant) =>
      _change('defaultPlant', state.copyWith(defaultPlant: plant));

  void setFinishAlert(bool on) =>
      _change('finishAlert', state.copyWith(finishAlert: on));

  /// Puts theme mode, color, font and text size back to the defaults and
  /// returns the previous settings (for Undo).
  AppSettings resetAppearance() {
    final before = state;
    const d = AppSettings();
    _changeAppearance(
      state.copyWith(
        themeMode: d.themeMode,
        seed: d.seed,
        font: d.font,
        textScale: d.textScale,
      ),
    );
    return before;
  }

  /// Undo of [resetAppearance].
  void restoreAppearance(AppSettings before) => _changeAppearance(
    state.copyWith(
      themeMode: before.themeMode,
      seed: before.seed,
      font: before.font,
      textScale: before.textScale,
    ),
  );
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);
