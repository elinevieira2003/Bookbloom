import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/supported_locales.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../l10n/generated/app_localizations.dart';
import 'settings_notifier.dart';

/// Phase 0: theme mode and language. The full settings arrive in Phase 6.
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
