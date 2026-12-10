import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// Friendly card for guests where a real account is needed (spec §3.1):
/// why, plus a "Create account" button. Guest books are kept (linking).
class GuestAccountCard extends StatelessWidget {
  const GuestAccountCard({super.key, required this.message, this.title});

  final String? title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      color: theme.colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.people_alt_rounded,
              size: 40,
              color: theme.colorScheme.onSecondaryContainer,
            ),
            const SizedBox(height: 8),
            if (title != null)
              Text(
                title!,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),
            const SizedBox(height: 4),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Center(
              child: FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(200, 48)),
                onPressed: () => context.go('/login'),
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: Text(l10n.createAccountButton),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
