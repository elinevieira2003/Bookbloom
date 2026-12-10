import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/supported_locales.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/palette.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../l10n/generated/app_localizations.dart';
import 'settings_notifier.dart';

/// Phase 0: theme mode, app colors and language. The full settings arrive in Phase 6.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final theme = Theme.of(context);
    final current = Localizations.localeOf(context).languageCode;

    return AppScaffold(
      title: l10n.navSettings,
      helpSection: 'settings',
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.settingsAppearance, style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          Text(l10n.settingsThemeMode, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                icon: const Icon(Icons.brightness_auto_rounded),
                label: Text(l10n.themeSystem),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: const Icon(Icons.light_mode_rounded),
                label: Text(l10n.themeLight),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: const Icon(Icons.dark_mode_rounded),
                label: Text(l10n.themeDark),
              ),
            ],
            selected: {settings.themeMode},
            onSelectionChanged: (s) => notifier.setThemeMode(s.first),
          ),
          const SizedBox(height: 20),
          Text(l10n.settingsColorTheme, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 4,
            runSpacing: 12,
            children: [
              for (final preset in SeedPreset.values)
                _ColorOption(
                  preset: preset,
                  label: _colorName(l10n, preset),
                  selected: settings.seed == preset,
                  onTap: () => notifier.setSeed(preset),
                ),
            ],
          ),
          const SizedBox(height: 24),
          Text(l10n.settingsLanguage, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          // Flag picker replaces this list in Phase 1.
          RadioGroup<String>(
            groupValue: current,
            onChanged: (code) => notifier.setLocale(Locale(code!)),
            child: Column(
              children: [
                for (final lang in availableLanguages)
                  RadioListTile<String>(
                    value: lang.locale.languageCode,
                    title: Text(lang.nativeName),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _colorName(AppLocalizations l10n, SeedPreset preset) => switch (preset) {
  SeedPreset.brown => l10n.colorBrown,
  SeedPreset.wine => l10n.colorWine,
  SeedPreset.petrol => l10n.colorPetrol,
  SeedPreset.rust => l10n.colorRust,
};

/// A round color swatch with its name; the chosen one shows a check mark.
class _ColorOption extends StatelessWidget {
  const _ColorOption({
    required this.preset,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final SeedPreset preset;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = AppTheme.lightScheme(preset).primary;
    final onColor =
        ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? Colors.white
        : Colors.black;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: SizedBox(
            width: 72,
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected
                          ? theme.colorScheme.onSurface
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: selected
                      ? Icon(Icons.check_rounded, color: onColor)
                      : null,
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: selected ? FontWeight.w700 : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
