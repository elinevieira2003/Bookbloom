import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/data/data_providers.dart';
import '../../core/widgets/messenger.dart';
import '../../l10n/generated/app_localizations.dart';
import '../books/book.dart';
import '../books/book_cover.dart';
import 'user_profile.dart';

/// Saves the ordered favorites and reloads every profile view once.
Future<bool> saveFavorites(
  WidgetRef ref,
  AppLocalizations l10n,
  List<Book> books,
) async {
  try {
    await ref.read(profileRepositoryProvider).setTopFavorites(
      ref.read(currentUidProvider),
      [for (final b in books) b.id],
    );
    ref.read(profileRefreshProvider.notifier).bump();
    return true;
  } catch (_) {
    showAppSnackBar(l10n.saveError);
    return false;
  }
}

/// "Pick a favorite": the person's own books, searchable. Returns the book.
Future<Book?> showFavoritePicker(
  BuildContext context, {
  required List<Book> books,
  required Set<String> exclude,
}) {
  return showModalBottomSheet<Book>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _PickerSheet(
      books: [
        for (final b in books)
          if (!exclude.contains(b.id)) b,
      ],
    ),
  );
}

class _PickerSheet extends StatefulWidget {
  const _PickerSheet({required this.books});

  final List<Book> books;

  @override
  State<_PickerSheet> createState() => _PickerSheetState();
}

class _PickerSheetState extends State<_PickerSheet> {
  String _filter = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final f = _filter.trim().toLowerCase();
    final shown = widget.books
        .where(
          (b) =>
              f.isEmpty ||
              b.title.toLowerCase().contains(f) ||
              b.info.authorsLabel.toLowerCase().contains(f),
        )
        .toList();
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.75,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                l10n.favoritesPickTitle,
                style: theme.textTheme.titleLarge,
              ),
            ),
            if (widget.books.length > 6)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  autofocus: true,
                  onChanged: (v) => setState(() => _filter = v),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search_rounded),
                    hintText: l10n.favoritesSearchHint,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
            Expanded(
              child: widget.books.isEmpty || shown.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          widget.books.isEmpty
                              ? l10n.favoritesNoBooks
                              : l10n.favoritesNoMatch,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: shown.length,
                      itemBuilder: (context, i) {
                        final b = shown[i];
                        return ListTile(
                          leading: BookCover(
                            title: b.title,
                            coverUrl: b.info.coverUrl,
                            author: b.authors.firstOrNull,
                            spine: b.spine,
                            width: 36,
                          ),
                          title: Text(b.title, maxLines: 2),
                          subtitle: b.authors.isEmpty
                              ? null
                              : Text(b.info.authorsLabel, maxLines: 1),
                          onTap: () => Navigator.of(context).pop(b),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Edit favorites: reorder (drag, or ↑/↓ buttons for keyboard and screen
/// readers), remove, add; then Save.
Future<void> showFavoritesEditor(
  BuildContext context, {
  required List<Book> favorites,
  required List<Book> allBooks,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _EditorSheet(favorites: favorites, allBooks: allBooks),
  );
}

class _EditorSheet extends ConsumerStatefulWidget {
  const _EditorSheet({required this.favorites, required this.allBooks});

  final List<Book> favorites;
  final List<Book> allBooks;

  @override
  ConsumerState<_EditorSheet> createState() => _EditorSheetState();
}

class _EditorSheetState extends ConsumerState<_EditorSheet> {
  late final List<Book> _items = [...widget.favorites];
  bool _saving = false;

  void _move(int from, int to) {
    if (to < 0 || to >= _items.length) return;
    setState(() => _items.insert(to, _items.removeAt(from)));
  }

  Future<void> _add() async {
    final book = await showFavoritePicker(
      context,
      books: widget.allBooks,
      exclude: {for (final b in _items) b.id},
    );
    if (book != null && mounted) setState(() => _items.add(book));
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    final ok = await saveFavorites(ref, l10n, _items);
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) {
      Navigator.of(context).pop();
      showAppSnackBar(l10n.favoritesSaved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.favoritesEditorTitle, style: theme.textTheme.titleLarge),
            Text(l10n.favoritesEditorHint, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            Flexible(
              child: ReorderableListView.builder(
                shrinkWrap: true,
                buildDefaultDragHandles: false,
                itemCount: _items.length,
                onReorderItem: _move,
                itemBuilder: (context, i) {
                  final b = _items[i];
                  return ListTile(
                    key: ValueKey(b.id),
                    contentPadding: EdgeInsets.zero,
                    leading: ReorderableDragStartListener(
                      index: i,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.drag_indicator_rounded),
                          const SizedBox(width: 4),
                          BookCover(
                            title: b.title,
                            coverUrl: b.info.coverUrl,
                            spine: b.spine,
                            width: 30,
                          ),
                        ],
                      ),
                    ),
                    title: Text(
                      '${i + 1}. ${b.title}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: l10n.moveUp,
                          onPressed: i == 0 ? null : () => _move(i, i - 1),
                          icon: const Icon(Icons.arrow_upward_rounded),
                        ),
                        IconButton(
                          tooltip: l10n.moveDown,
                          onPressed: i == _items.length - 1
                              ? null
                              : () => _move(i, i + 1),
                          icon: const Icon(Icons.arrow_downward_rounded),
                        ),
                        IconButton(
                          tooltip: l10n.removeFavorite,
                          onPressed: () => setState(() => _items.removeAt(i)),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            if (_items.length < UserProfile.maxFavorites)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: _add,
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.favoritesAdd),
                ),
              ),
            const SizedBox(height: 12),
            FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              onPressed: _saving ? null : _save,
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
