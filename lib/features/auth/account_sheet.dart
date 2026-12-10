import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/breakpoints.dart';
import '../../core/widgets/user_avatar.dart';
import '../../l10n/generated/app_localizations.dart';
import 'app_user.dart';
import 'auth_providers.dart';

/// Opens the account panel: bottom sheet on phones, dialog on larger
/// screens (spec §8.8).
Future<void> showAccountSheet(BuildContext context) {
  if (windowSizeOf(context) == WindowSize.compact) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => const AccountPanel(),
    );
  }
  return showDialog<void>(
    context: context,
    builder: (_) => const Dialog(child: AccountPanel()),
  );
}

/// Avatar, name, email (or the guest explanation) and Log out.
class AccountPanel extends ConsumerWidget {
  const AccountPanel({super.key});

  Future<void> _logOut(BuildContext context, WidgetRef ref) async {
    final user = ref.read(authStateProvider).value;
    if (user?.isGuest ?? false) {
      // Irreversible for guests: confirm first (spec §10.4).
      final l10n = AppLocalizations.of(context);
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.warning_amber_rounded),
          title: Text(l10n.logoutGuestTitle),
          content: Text(l10n.logoutGuestBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error,
                foregroundColor: Theme.of(ctx).colorScheme.onError,
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l10n.logoutGuestConfirm),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    if (context.mounted) Navigator.of(context).pop();
    await ref.read(authRepositoryProvider).signOut();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final user = ref.watch(authStateProvider).value;
    final isGuest = user == null || user.isGuest;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(child: UserAvatar(user: user, radius: 36)),
            const SizedBox(height: 12),
            if (isGuest) ...[
              Text(
                l10n.accountGuest,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.accountGuestInfo,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ] else
              _MemberNames(user: user),
            const SizedBox(height: 20),
            if (isGuest) ...[
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: Text(l10n.accountSignInOrCreate),
                onPressed: () {
                  Navigator.of(context).pop();
                  context.go('/login');
                },
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.logout_rounded),
                label: Text(l10n.accountLogOut),
                onPressed: () => _logOut(context, ref),
              ),
            ] else
              FilledButton.tonalIcon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.logout_rounded),
                label: Text(l10n.accountLogOut),
                onPressed: () => _logOut(context, ref),
              ),
            const SizedBox(height: 4),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.close),
            ),
          ],
        ),
      ),
    );
  }
}

/// Name, @username (read from Firestore with a FutureBuilder) and email.
/// Without a real display name, the @username is the main name.
class _MemberNames extends ConsumerStatefulWidget {
  const _MemberNames({required this.user});

  final AppUser user;

  @override
  ConsumerState<_MemberNames> createState() => _MemberNamesState();
}

class _MemberNamesState extends ConsumerState<_MemberNames> {
  late Future<String?> _username = _load();

  Future<String?> _load() =>
      ref.read(userProfileRepositoryProvider).getUsername(widget.user.uid);

  @override
  void didUpdateWidget(_MemberNames old) {
    super.didUpdateWidget(old);
    if (old.user.uid != widget.user.uid) _username = _load();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = widget.user;
    final realName = user.displayName?.trim();
    final hasName = realName != null && realName.isNotEmpty;
    return FutureBuilder<String?>(
      future: _username,
      builder: (context, snap) {
        final handle = snap.data == null ? null : '@${snap.data}';
        final title = hasName ? realName : (handle ?? user.friendlyName ?? '');
        final lines = [
          if (hasName && handle != null) handle,
          if (user.email != null) user.email!,
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge,
            ),
            for (final line in lines) ...[
              const SizedBox(height: 4),
              Text(
                line,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
