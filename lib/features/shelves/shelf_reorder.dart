import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/messenger.dart';
import '../../l10n/generated/app_localizations.dart';
import '../books/book.dart';
import '../books/book_actions.dart';

/// Shows [after] right away (via [apply]), saves it, and offers Undo
/// (spec §10.4). If saving fails, the old order comes back.
Future<void> saveShelfOrder({
  required WidgetRef ref,
  required AppLocalizations l10n,
  required List<Book> before,
  required List<Book> after,
  required void Function(List<Book> books) apply,
}) async {
  apply(after);
  HapticFeedback.selectionClick();
  final actions = ref.read(bookActionsProvider);
  try {
    await actions.reorderShelf(after);
    showAppSnackBar(
      l10n.shelfOrderSaved,
      actionLabel: l10n.undo,
      onAction: () async {
        apply(before);
        try {
          await actions.reorderShelf(before);
        } catch (_) {
          showAppSnackBar(l10n.saveError);
        }
      },
    );
  } catch (_) {
    apply(before);
    showAppSnackBar(l10n.saveError);
  }
}
