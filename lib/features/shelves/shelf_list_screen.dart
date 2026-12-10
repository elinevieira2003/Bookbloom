import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/data/data_providers.dart';
import '../../core/widgets/data_future_builder.dart';
import '../../core/widgets/help_button.dart';
import '../../core/widgets/state_views.dart';
import '../../l10n/generated/app_localizations.dart';
import '../books/book.dart';
import '../books/book_cover.dart';
import '../books/rating_widgets.dart';
import 'book_spine.dart';
import 'shelf_reorder.dart';

/// "See all": every book on one shelf as a simple list (spec §8.2).
class ShelfListScreen extends ConsumerWidget {
  const ShelfListScreen({super.key, required this.status});

  final BookStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(statusLabel(l10n, status)),
        actions: const [
          HelpButton(section: 'shelves'),
          SizedBox(width: 8),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: DataFutureBuilder<List<Book>>(
            load: () async => sortForShelf(
              (await ref.read(bookRepositoryProvider).listBooks()).where(
                (b) => b.status == status,
              ),
            ),
            refresh: booksRefreshProvider,
            isEmpty: (books) => books.isEmpty,
            empty: (_) => EmptyState(
              message: l10n.emptyShelfGeneric,
              actionLabel: l10n.addBook,
              onAction: () => context.push('/search'),
            ),
            builder: (context, books) => _ReorderableShelfList(books: books),
          ),
        ),
      ),
    );
  }
}

/// The shelf as a list the person can put in any order: long-press and
/// drag a row, or use the up/down arrows (keyboard and screen readers).
class _ReorderableShelfList extends ConsumerStatefulWidget {
  const _ReorderableShelfList({required this.books});

  final List<Book> books;

  @override
  ConsumerState<_ReorderableShelfList> createState() =>
      _ReorderableShelfListState();
}

class _ReorderableShelfListState extends ConsumerState<_ReorderableShelfList> {
  late List<Book> _books = widget.books;

  @override
  void didUpdateWidget(_ReorderableShelfList old) {
    super.didUpdateWidget(old);
    if (!identical(old.books, widget.books)) _books = widget.books;
  }

  void _move(int from, int to) {
    if (from == to || to < 0 || to >= _books.length) return;
    saveShelfOrder(
      ref: ref,
      l10n: AppLocalizations.of(context),
      before: _books,
      after: moveInShelf(_books, _books[from], to),
      apply: (books) {
        if (mounted) setState(() => _books = books);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return ReorderableListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      buildDefaultDragHandles: false,
      header: _books.length < 2
          ? null
          : Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(
                l10n.reorderHint,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
      itemCount: _books.length,
      onReorderItem: _move,
      itemBuilder: (context, i) {
        final b = _books[i];
        final percent = b.progressPercent;
        return ReorderableDelayedDragStartListener(
          key: ValueKey(b.id),
          index: i,
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  minVerticalPadding: 12,
                  contentPadding: const EdgeInsetsDirectional.only(
                    start: 16,
                    end: 4,
                  ),
                  leading: BookCover(
                    title: b.title,
                    coverUrl: b.info.coverUrl,
                    spine: b.spine,
                    width: 40,
                  ),
                  title: Text(
                    b.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        b.authors.isEmpty
                            ? l10n.unknownAuthor
                            : b.authors.join(', '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(
                        children: [
                          if (b.rating != null) StarsDisplay(rating: b.rating!),
                          if (b.favorite)
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                start: 6,
                              ),
                              child: Icon(
                                Icons.favorite_rounded,
                                size: 16,
                                color: theme.colorScheme.error,
                                semanticLabel: l10n.favorite,
                              ),
                            ),
                        ],
                      ),
                      if (b.status == BookStatus.reading && percent != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: LinearProgressIndicator(
                            value: percent / 100,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                    ],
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
                        onPressed: i == _books.length - 1
                            ? null
                            : () => _move(i, i + 1),
                        icon: const Icon(Icons.arrow_downward_rounded),
                      ),
                    ],
                  ),
                  onTap: () => context.push('/book/${b.id}'),
                ),
                if (i < _books.length - 1) const Divider(height: 1),
              ],
            ),
          ),
        );
      },
    );
  }
}
