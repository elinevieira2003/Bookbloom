import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/account_sheet.dart';
import '../../features/auth/auth_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'user_avatar.dart';

/// Avatar button, top-right on every main screen. Opens the account panel.
class AccountButton extends ConsumerWidget {
  const AccountButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authStateProvider).value;
    return IconButton(
      tooltip: l10n.accountTooltip,
      icon: UserAvatar(user: user),
      onPressed: () => showAccountSheet(context),
    );
  }
}
