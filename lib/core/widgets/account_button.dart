import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../utils/breakpoints.dart';

/// Avatar button, top-right on every main screen. Opens the account sheet
/// (bottom sheet on phones, dialog on larger screens).
/// Phase 1 fills in the real account (email, log out).
class AccountButton extends StatelessWidget {
  const AccountButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return IconButton(
      tooltip: l10n.accountTooltip,
      icon: CircleAvatar(
        radius: 16,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        child: Icon(
          Icons.person_rounded,
          size: 20,
          color: Theme.of(context).colorScheme.onPrimaryContainer,
        ),
      ),
      onPressed: () => _open(context),
    );
  }

  void _open(BuildContext context) {
    if (windowSizeOf(context) == WindowSize.compact) {
      showModalBottomSheet<void>(
        context: context,
        builder: (_) => const _AccountContent(),
      );
    } else {
      showDialog<void>(
        context: context,
        builder: (_) => const Dialog(child: _AccountContent()),
      );
    }
  }
}

class _AccountContent extends StatelessWidget {
  const _AccountContent();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: theme.colorScheme.primaryContainer,
              child: Icon(
                Icons.person_rounded,
                size: 36,
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 12),
            Text(l10n.accountGuest, style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(l10n.accountGuestInfo, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.close),
            ),
          ],
        ),
      ),
    );
  }
}
