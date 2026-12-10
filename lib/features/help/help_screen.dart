import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// Placeholder Help screen (Phase 0). Opens at [section].
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key, this.section});

  final String? section;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sectionName = switch (section) {
      'shelves' => l10n.navShelves,
      'focus' => l10n.navFocus,
      'friends' => l10n.navFriends,
      'profile' => l10n.navProfile,
      'settings' => l10n.navSettings,
      'account' => l10n.accountTooltip,
      'adding' => l10n.helpAdding,
      _ => null,
    };
    return Scaffold(
      appBar: AppBar(title: Text(l10n.helpTitle)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.help_outline_rounded,
                size: 72,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.helpPlaceholder,
                style: theme.textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              if (sectionName != null) ...[
                const SizedBox(height: 8),
                Text(
                  l10n.helpSectionLabel(sectionName),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
