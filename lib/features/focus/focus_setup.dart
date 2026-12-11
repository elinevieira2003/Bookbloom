import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/data/data_providers.dart';
import '../../core/widgets/data_future_builder.dart';
import '../../core/widgets/messenger.dart';
import '../../core/widgets/state_views.dart';
import '../../l10n/generated/app_localizations.dart';
import '../books/book.dart';
import '../books/book_actions.dart';
import '../books/book_cover.dart';
import '../help/tour/tour_anchor.dart';
import '../settings/settings_notifier.dart';
import 'focus_session.dart';
import 'focus_session_notifier.dart';
import 'plant_labels.dart';
import 'plant_painter.dart';

/// Timer setup (spec §8.4), dead simple: pick the book, check the starting
/// page, choose a plant, Start.
class FocusSetup extends ConsumerWidget {
  const FocusSetup({super.key, this.preselectedBookId});

  /// From `/focus?book=id` (the "Start focus session" button on a book).
  final String? preselectedBookId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return DataFutureBuilder<List<Book>>(
      load: () => ref.read(bookRepositoryProvider).listBooks(),
      refresh: booksRefreshProvider,
      loading: (_) => const LoadingSkeleton(shelves: 1),
      isEmpty: (books) => books.every((b) => b.status == BookStatus.read),
      empty: (context) => EmptyState(
        icon: Icons.spa_rounded,
        illustration: PlantView(
          type: PlantType.flower,
          growth: 1,
          size: 96,
          semanticLabel: l10n.plantSemantic(l10n.plantFlower, 25),
        ),
        message: l10n.focusNoBooks,
        actionLabel: l10n.addBook,
        onAction: () => context.push('/search'),
      ),
      builder: (context, books) =>
          _SetupForm(books: books, preselectedBookId: preselectedBookId),
    );
  }
}

class _SetupForm extends ConsumerStatefulWidget {
  const _SetupForm({required this.books, this.preselectedBookId});

  final List<Book> books;
  final String? preselectedBookId;

  @override
  ConsumerState<_SetupForm> createState() => _SetupFormState();
}

class _SetupFormState extends ConsumerState<_SetupForm> {
  final _formKey = GlobalKey<FormState>();
  final _page = TextEditingController();
  String? _selectedId;
  late PlantType _plant = ref.read(settingsProvider).defaultPlant;
  String? _movingId;

  List<Book> get _reading =>
      widget.books.where((b) => b.status == BookStatus.reading).toList();
  List<Book> get _want =>
      widget.books.where((b) => b.status == BookStatus.want).toList();
  Book? get _selected => _reading.where((b) => b.id == _selectedId).firstOrNull;

  @override
  void initState() {
    super.initState();
    _pick(widget.preselectedBookId);
  }

  @override
  void didUpdateWidget(_SetupForm old) {
    super.didUpdateWidget(old);
    if (widget.preselectedBookId != old.preselectedBookId &&
        widget.preselectedBookId != null) {
      _pick(widget.preselectedBookId);
    } else if (_selected == null) {
      _pick(_movingId);
    }
  }

  /// Selects [id] if it is on the Reading shelf, else the first Reading book.
  void _pick(String? id) {
    final reading = _reading;
    final book =
        reading.where((b) => b.id == id).firstOrNull ?? reading.firstOrNull;
    _selectedId = book?.id;
    _page.text = '${book?.currentPage ?? 0}';
  }

  @override
  void dispose() {
    _page.dispose();
    super.dispose();
  }

  Future<void> _startReading(Book book) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _movingId = book.id);
    try {
      await ref
          .read(bookActionsProvider)
          .changeStatus(book, BookStatus.reading);
    } catch (_) {
      showAppSnackBar(l10n.saveError);
      if (mounted) setState(() => _movingId = null);
    }
  }

  void _start() {
    final book = _selected;
    if (book == null || !(_formKey.currentState?.validate() ?? false)) return;
    ref
        .read(focusSessionProvider.notifier)
        .start(
          bookId: book.id,
          bookTitle: book.title,
          startPage: int.parse(_page.text),
          pageCount: book.pageCount,
          plant: _plant,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final reading = _reading;
    final selected = _selected;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _StepTitle(number: 1, text: l10n.focusWhatReading),
          if (reading.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                l10n.focusNoReading,
                style: theme.textTheme.bodyLarge,
              ),
            ),
            for (final book in _want)
              _BookTile(
                book: book,
                trailing: _movingId == book.id
                    ? const SizedBox.square(
                        dimension: 24,
                        child: CircularProgressIndicator(strokeWidth: 3),
                      )
                    : FilledButton.tonal(
                        onPressed: _movingId == null
                            ? () => _startReading(book)
                            : null,
                        child: Text(l10n.focusStartReading),
                      ),
              ),
          ] else
            for (final book in reading)
              _BookTile(
                book: book,
                selected: book.id == _selectedId,
                onTap: () => setState(() {
                  _selectedId = book.id;
                  _page.text = '${book.currentPage}';
                }),
              ),
          if (selected != null) ...[
            const SizedBox(height: 20),
            _StepTitle(number: 2, text: l10n.focusStartPage),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: SizedBox(
                width: 200,
                child: TextFormField(
                  controller: _page,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: l10n.pageNumber,
                    suffixText: selected.pageCount == null
                        ? null
                        : '/ ${selected.pageCount}',
                    border: const OutlineInputBorder(),
                  ),
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    if (n == null) return l10n.validationPage;
                    final total = selected.pageCount;
                    if (total != null && n > total) {
                      return l10n.validationPageMax(total);
                    }
                    return null;
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            _StepTitle(number: 3, text: l10n.focusChoosePlant),
            const SizedBox(height: 8),
            TourAnchor(
              id: 'focus.plants',
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final p in PlantType.values) ...[
                    if (p != PlantType.values.first) const SizedBox(width: 8),
                    Expanded(
                      child: _PlantCard(
                        type: p,
                        selected: p == _plant,
                        onTap: () => setState(() => _plant = p),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                textStyle: theme.textTheme.titleMedium,
              ),
              onPressed: _start,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l10n.focusStart),
            ),
          ],
        ],
      ),
    );
  }
}

class _StepTitle extends StatelessWidget {
  const _StepTitle({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          child: Text('$number', style: const TextStyle(fontSize: 14)),
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: theme.textTheme.titleMedium)),
      ],
    );
  }
}

class _BookTile extends StatelessWidget {
  const _BookTile({
    required this.book,
    this.selected = false,
    this.onTap,
    this.trailing,
  });

  final Book book;
  final bool selected;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Material(
        color: selected
            ? scheme.secondaryContainer
            : scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          selected: selected,
          onTap: onTap,
          contentPadding: const EdgeInsetsDirectional.fromSTEB(12, 6, 12, 6),
          leading: BookCover(
            title: book.title,
            coverUrl: book.info.coverUrl,
            author: book.authors.firstOrNull,
            spine: book.spine,
            width: 36,
          ),
          title: Text(book.title, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: book.authors.isEmpty
              ? null
              : Text(book.info.authorsLabel, maxLines: 1),
          trailing:
              trailing ??
              (onTap == null
                  ? null
                  : Icon(
                      selected
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: selected ? scheme.primary : null,
                    )),
        ),
      ),
    );
  }
}

class _PlantCard extends StatelessWidget {
  const _PlantCard({
    required this.type,
    required this.selected,
    required this.onTap,
  });

  final PlantType type;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final name = plantName(l10n, type);
    return Semantics(
      button: true,
      selected: selected,
      label: '$name, ${l10n.plantGrowTime(type.growTime.inMinutes)}',
      excludeSemantics: true,
      child: Material(
        color: selected
            ? scheme.secondaryContainer
            : scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(6, 10, 6, 12),
            child: Column(
              children: [
                PlantView(type: type, growth: 4, size: 72, semanticLabel: name),
                const SizedBox(height: 4),
                Text(
                  name,
                  style: theme.textTheme.titleSmall,
                  textAlign: TextAlign.center,
                ),
                Text(
                  l10n.plantGrowTime(type.growTime.inMinutes),
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
