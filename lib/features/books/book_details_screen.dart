import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/data/data_providers.dart';
import '../../core/utils/breakpoints.dart';
import '../../core/widgets/data_future_builder.dart';
import '../../core/widgets/help_button.dart';
import '../../core/widgets/messenger.dart';
import '../../core/widgets/state_views.dart';
import '../../l10n/generated/app_localizations.dart';
import '../focus/focus_session.dart';
import '../shelves/book_spine.dart';
import 'book.dart';
import 'book_actions.dart';
import 'book_cover.dart';
import 'rating_widgets.dart';

/// Book details (spec §8.3): status, rating, favorite, progress, focus,
/// session history and delete (with Undo).
class BookDetailsScreen extends ConsumerWidget {
  const BookDetailsScreen({super.key, required this.bookId});

  final String bookId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.bookDetailsTitle),
        actions: const [
          HelpButton(section: 'shelves'),
          SizedBox(width: 8),
        ],
      ),
      body: DataFutureBuilder<Book?>(
        load: () => ref.read(bookRepositoryProvider).getBook(bookId),
        refresh: booksRefreshProvider,
        loading: (_) => const Center(child: LoadingSkeleton(shelves: 1)),
        isEmpty: (b) => b == null,
        empty: (_) => EmptyState(
          icon: Icons.search_off_rounded,
          message: l10n.bookNotFound,
          actionLabel: l10n.backToShelves,
          onAction: () => context.go('/shelves'),
        ),
        builder: (_, book) => _BookDetails(initial: book!),
      ),
    );
  }
}

class _BookDetails extends ConsumerStatefulWidget {
  const _BookDetails({required this.initial});

  final Book initial;

  @override
  ConsumerState<_BookDetails> createState() => _BookDetailsState();
}

class _BookDetailsState extends ConsumerState<_BookDetails> {
  late Book _book = widget.initial;
  late double _page = _book.currentPage.toDouble();

  @override
  void didUpdateWidget(covariant _BookDetails old) {
    super.didUpdateWidget(old);
    if (old.initial != widget.initial) {
      _book = widget.initial;
      _page = _book.currentPage.toDouble();
    }
  }

  BookActions get _actions => ref.read(bookActionsProvider);

  Future<void> _apply(Future<Book> Function() change) async {
    final error = AppLocalizations.of(context).saveError;
    try {
      final updated = await change();
      if (mounted) setState(() => _book = updated);
    } catch (_) {
      showAppSnackBar(error);
    }
  }

  /// Snackbar with Undo. Captures what it needs up front, because the
  /// screen may already be closed when Undo is tapped (after a delete).
  void _undoable(String message, Book before) {
    final l10n = AppLocalizations.of(context);
    final actions = _actions;
    rootMessengerKey.currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () => actions.restore(before),
          ),
        ),
      );
  }

  Future<void> _changeStatus(BookStatus status) async {
    final l10n = AppLocalizations.of(context);
    final before = _book;
    HapticFeedback.selectionClick();
    await _apply(() => _actions.changeStatus(_book, status));
    _page = _book.currentPage.toDouble();
    _undoable(l10n.movedToShelf(statusLabel(l10n, status)), before);
  }

  Future<void> _setFavorite(bool v) async {
    final l10n = AppLocalizations.of(context);
    final before = _book;
    await _apply(() => _actions.setFavorite(_book, v));
    if (!v) _undoable(l10n.removedFavorite, before);
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final book = _book;
    try {
      await _actions.delete(book);
    } catch (_) {
      showAppSnackBar(l10n.saveError);
      return;
    }
    if (!mounted) return;
    _undoable(l10n.deletedBook(book.title), book);
    context.go('/shelves');
  }

  Future<void> _editPage() async {
    final total = _book.pageCount;
    final page = await showDialog<int>(
      context: context,
      builder: (_) => _PageDialog(current: _book.currentPage, total: total),
    );
    if (page != null) {
      setState(() => _page = page.toDouble());
      await _apply(() => _actions.setCurrentPage(_book, page));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final b = _book;
    final wide = windowSizeOf(context) == WindowSize.expanded;

    final header = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Hero(
          tag: spineHeroTag(b.id),
          child: BookCover(
            title: b.title,
            coverUrl: b.info.coverUrl,
            author: b.authors.firstOrNull,
            spine: b.spine,
            width: 104,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(b.title, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                b.authors.isEmpty ? l10n.unknownAuthor : b.authors.join(', '),
                style: theme.textTheme.bodyLarge,
              ),
              if (b.pageCount != null)
                Text(
                  l10n.pagesCount(b.pageCount!),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: HeartButton(
                  favorite: b.favorite,
                  onChanged: _setFavorite,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    final status = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.shelfLabel, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<BookStatus>(
          segments: [
            for (final s in BookStatus.values)
              ButtonSegment(value: s, label: Text(statusLabel(l10n, s))),
          ],
          selected: {b.status},
          onSelectionChanged: (s) => _changeStatus(s.first),
        ),
        const SizedBox(height: 24),
        Text(l10n.ratingLabel, style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [
            StarRating(
              rating: b.rating,
              onChanged: (v) => _apply(() => _actions.setRating(_book, v)),
            ),
            if (b.rating != null)
              TextButton(
                onPressed: () => _apply(() => _actions.setRating(_book, null)),
                child: Text(l10n.removeRating),
              ),
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          child: b.status == BookStatus.reading
              ? _progress(l10n, theme)
              : const SizedBox(width: double.infinity),
        ),
      ],
    );

    final history = _SessionHistory(bookId: b.id);

    final deleteButton = Center(
      child: TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
        onPressed: _delete,
        icon: const Icon(Icons.delete_outline_rounded),
        label: Text(l10n.deleteBook),
      ),
    );

    if (wide) {
      return Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [header, const SizedBox(height: 24), status],
                  ),
                ),
                const SizedBox(width: 32),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      history,
                      const SizedBox(height: 16),
                      deleteButton,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(
          // Extra bottom room so a snackbar never covers the last button.
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          children: [
            header,
            const SizedBox(height: 24),
            status,
            const SizedBox(height: 24),
            history,
            const SizedBox(height: 16),
            deleteButton,
          ],
        ),
      ),
    );
  }

  Widget _progress(AppLocalizations l10n, ThemeData theme) {
    final total = _book.pageCount;
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.progressLabel, style: theme.textTheme.titleMedium),
          Row(
            children: [
              Expanded(
                child: Text(
                  total == null
                      ? l10n.pageOnly(_page.round())
                      : l10n.pageOf(_page.round(), total),
                  style: theme.textTheme.bodyLarge,
                ),
              ),
              TextButton.icon(
                onPressed: _editPage,
                icon: const Icon(Icons.edit_rounded, size: 18),
                label: Text(l10n.editPage),
              ),
            ],
          ),
          if (total != null && total > 0)
            Slider(
              value: _page.clamp(0, total.toDouble()),
              max: total.toDouble(),
              divisions: total,
              label: '${_page.round()}',
              semanticFormatterCallback: (v) => l10n.pageOf(v.round(), total),
              onChanged: (v) => setState(() => _page = v),
              onChangeEnd: (v) =>
                  _apply(() => _actions.setCurrentPage(_book, v.round())),
            ),
          const SizedBox(height: 8),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: () => context.go('/focus?book=${_book.id}'),
            icon: const Icon(Icons.spa_rounded),
            label: Text(l10n.startFocus),
          ),
        ],
      ),
    );
  }
}

class _SessionHistory extends ConsumerWidget {
  const _SessionHistory({required this.bookId});

  final String bookId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final date = DateFormat.yMMMd(Localizations.localeOf(context).toString());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.sessionsTitle, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        DataFutureBuilder<List<FocusSession>>(
          load: () =>
              ref.read(sessionRepositoryProvider).sessionsForBook(bookId),
          refresh: sessionsRefreshProvider,
          loading: (_) => const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: LinearProgressIndicator()),
          ),
          isEmpty: (s) => s.isEmpty,
          empty: (_) => Text(
            l10n.sessionsEmpty,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          builder: (_, sessions) => Column(
            children: [
              for (final s in sessions)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.spa_rounded),
                  title: Text(date.format(s.endedAt)),
                  subtitle: Text(
                    '${l10n.minutesCount(s.minutes)} · ${l10n.pagesReadCount(s.pagesRead)}',
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PageDialog extends StatefulWidget {
  const _PageDialog({required this.current, required this.total});

  final int current;
  final int? total;

  @override
  State<_PageDialog> createState() => _PageDialogState();
}

class _PageDialogState extends State<_PageDialog> {
  late final _c = TextEditingController(text: '${widget.current}');
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop(int.parse(_c.text));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final total = widget.total;
    return AlertDialog(
      title: Text(l10n.whichPage),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _c,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onFieldSubmitted: (_) => _save(),
          decoration: InputDecoration(
            labelText: l10n.pageNumber,
            suffixText: total == null ? null : '/ $total',
            border: const OutlineInputBorder(),
          ),
          validator: (v) {
            final n = int.tryParse(v ?? '');
            if (n == null) return l10n.validationPage;
            if (total != null && n > total) {
              return l10n.validationPageMax(total);
            }
            return null;
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.save)),
      ],
    );
  }
}
