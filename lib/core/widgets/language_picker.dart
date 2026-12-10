import 'package:country_flags/country_flags.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/settings/settings_notifier.dart';
import '../../l10n/generated/app_localizations.dart';
import '../l10n/supported_locales.dart';
import '../utils/breakpoints.dart';

/// A small rounded SVG flag (emoji flags don't render on Windows, spec §4).
class LanguageFlag extends StatelessWidget {
  const LanguageFlag({super.key, required this.language, this.width = 28});

  final AppLanguage language;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: language.nativeName,
      excludeSemantics: true,
      child: CountryFlag.fromCountryCode(
        language.flagCountry,
        theme: ImageTheme(
          width: width,
          height: width * 0.7,
          shape: const RoundedRectangle(4),
        ),
      ),
    );
  }
}

/// Button with the current flag + language name. Opens [showLanguagePicker].
class LanguageButton extends ConsumerWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final current = languageFor(Localizations.localeOf(context));
    return Tooltip(
      message: l10n.languageButtonTooltip,
      child: TextButton.icon(
        style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
        onPressed: () => showLanguagePicker(context),
        icon: LanguageFlag(language: current, width: 24),
        label: Text(current.nativeName),
      ),
    );
  }
}

/// Settings row with the current flag + language name.
class LanguageTile extends StatelessWidget {
  const LanguageTile({super.key});

  @override
  Widget build(BuildContext context) {
    final current = languageFor(Localizations.localeOf(context));
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: LanguageFlag(language: current),
      title: Text(current.nativeName),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => showLanguagePicker(context),
    );
  }
}

/// Searchable grid of flags with native names; the current one is checked.
/// Bottom sheet on phones, dialog on larger screens. Changing the language
/// updates the whole app instantly.
Future<void> showLanguagePicker(BuildContext context) {
  if (windowSizeOf(context) == WindowSize.compact) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const FractionallySizedBox(
        heightFactor: 0.75,
        child: _LanguagePicker(),
      ),
    );
  }
  return showDialog<void>(
    context: context,
    builder: (_) => const Dialog(
      child: SizedBox(width: 560, height: 520, child: _LanguagePicker()),
    ),
  );
}

class _LanguagePicker extends ConsumerStatefulWidget {
  const _LanguagePicker();

  @override
  ConsumerState<_LanguagePicker> createState() => _LanguagePickerState();
}

class _LanguagePickerState extends ConsumerState<_LanguagePicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final currentCode = Localizations.localeOf(context).languageCode;
    final q = _query.trim().toLowerCase();
    final languages = availableLanguages
        .where(
          (l) =>
              q.isEmpty ||
              l.nativeName.toLowerCase().contains(q) ||
              l.englishName.toLowerCase().contains(q) ||
              l.locale.languageCode.startsWith(q),
        )
        .toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.languagePickerTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search_rounded),
              hintText: l10n.languageSearch,
              border: const OutlineInputBorder(),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: languages.isEmpty
                ? Center(child: Text(l10n.languageNoResults))
                : GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 220,
                          mainAxisExtent: 64,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                    itemCount: languages.length,
                    itemBuilder: (context, i) {
                      final lang = languages[i];
                      final selected = lang.locale.languageCode == currentCode;
                      return _LanguageOption(
                        language: lang,
                        selected: selected,
                        onTap: () {
                          ref
                              .read(settingsProvider.notifier)
                              .setLocale(lang.locale);
                          Navigator.of(context).pop();
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? scheme.secondaryContainer : scheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: selected ? scheme.primary : Colors.transparent,
            width: 2,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
            child: Row(
              children: [
                LanguageFlag(language: language, width: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    language.nativeName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: selected ? FontWeight.w700 : null,
                    ),
                  ),
                ),
                if (selected)
                  Icon(Icons.check_circle_rounded, color: scheme.primary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
