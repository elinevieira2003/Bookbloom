import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/data/data_providers.dart';
import '../../core/utils/breakpoints.dart';
import '../../core/utils/motion.dart';
import '../../core/widgets/help_button.dart';
import '../../core/widgets/messenger.dart';
import '../../core/widgets/state_views.dart';
import '../../l10n/generated/app_localizations.dart';
import '../shelves/book_spine.dart';
import 'book.dart';
import 'book_actions.dart';
import 'book_cover.dart';
import 'book_search_api.dart';
import 'rating_widgets.dart';

/// Search → tap a result → pick a shelf: a book is added in 3 taps
/// (spec §7.3). One field for title, author or ISBN, 600 ms debounce.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  SearchLanguage? _language;
  String _query = '';
  Future<List<BookInfo>>? _future;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _language ??= SearchLanguage.forAppLanguage(
      Localizations.localeOf(context).languageCode,
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () => _search(text));
  }

  void _search(String text) {
    final q = text.trim();
    setState(() {
      _query = q;
      _future = q.isEmpty
          ? null
          : ref.read(bookSearchApiProvider).search(q, language: _language!);
    });
  }

  void _setLanguage(SearchLanguage l) {
    setState(() => _language = l);
    if (_query.isNotEmpty) _search(_query);
  }

  Future<void> _manualAdd() async {
    final info = await showDialog<BookInfo>(
      context: context,
      builder: (_) => _ManualAddDialog(initialTitle: _query),
    );
    if (info != null && mounted) await _pickShelf(info);
  }

  Future<void> _pickShelf(BookInfo info) async {
    final added = await showAddToShelfSheet(context, info);
    if (added && mounted) context.go('/shelves');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.addBook),
        actions: const [
          HelpButton(section: 'adding'),
          SizedBox(width: 8),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: TextField(
                  controller: _controller,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  onChanged: _onChanged,
                  onSubmitted: (t) {
                    _debounce?.cancel();
                    _search(t);
                  },
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search_rounded),
                    hintText: l10n.searchHint,
                    border: const OutlineInputBorder(),
                    suffixIcon: _controller.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: l10n.clearSearch,
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () {
                              _controller.clear();
                              _search('');
                            },
                          ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 8,
                  children: [
                    for (final (lang, label) in [
                      (SearchLanguage.portuguese, l10n.searchLangPt),
                      (SearchLanguage.english, l10n.searchLangEn),
                      (SearchLanguage.all, l10n.searchLangAll),
                    ])
                      ChoiceChip(
                        label: Text(label),
                        selected: _language == lang,
                        onSelected: (_) => _setLanguage(lang),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Expanded(child: _results(l10n)),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    onPressed: _manualAdd,
                    icon: const Icon(Icons.edit_note_rounded),
                    label: Text(l10n.addManually),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _results(AppLocalizations l10n) {
    final future = _future;
    if (future == null) {
      return EmptyState(
        icon: Icons.menu_book_rounded,
        message: l10n.searchIntro,
      );
    }
    return FutureBuilder<List<BookInfo>>(
      future: future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const _ResultsSkeleton();
        }
        if (snap.hasError) {
          return ErrorState(
            message: l10n.searchError,
            onRetry: () => _search(_query),
          );
        }
        final results = snap.data!;
        if (results.isEmpty) {
          return EmptyState(
            icon: Icons.search_off_rounded,
            message: l10n.searchNoResults(_query),
            actionLabel: l10n.addManually,
            onAction: _manualAdd,
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: results.length,
          separatorBuilder: (_, _) => const Divider(height: 1, indent: 88),
          itemBuilder: (_, i) => _ResultTile(
            info: results[i],
            onTap: () => _pickShelf(results[i]),
          ),
        );
      },
    );
  }
}

class _ResultTile extends StatelessWidget {
  const _ResultTile({required this.info, required this.onTap});

  final BookInfo info;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final details = [
      if (info.year != null) '${info.year}',
      if (info.pageCount != null) l10n.pagesCount(info.pageCount!),
    ].join(' · ');
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            BookCover(
              title: info.title,
              coverUrl: info.coverUrl,
              author: info.authors.firstOrNull,
              width: 56,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    info.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    info.authors.isEmpty
                        ? l10n.unknownAuthor
                        : info.authorsLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                  if (details.isNotEmpty)
                    Text(
                      details,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            const Icon(Icons.add_circle_outline_rounded),
          ],
        ),
      ),
    );
  }
}

class _ResultsSkeleton extends StatelessWidget {
  const _ResultsSkeleton();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.loadingLabel,
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (var i = 0; i < 5; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 84,
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 14,
                          color: scheme.surfaceContainerHighest,
                        ),
                        const SizedBox(height: 8),
                        FractionallySizedBox(
                          widthFactor: 0.6,
                          child: Container(
                            height: 12,
                            color: scheme.surfaceContainerHigh,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// "Add to shelf": pick a shelf (Want to read is picked already), optional
/// stars and heart, then confirm with "Add".
/// Returns true if the book was added. Shows a snackbar with Undo.
Future<bool> showAddToShelfSheet(BuildContext context, BookInfo info) async {
  final compact = windowSizeOf(context) == WindowSize.compact;
  final result = compact
      ? await showModalBottomSheet<bool>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          builder: (_) => _AddToShelfSheet(info: info),
        )
      : await showDialog<bool>(
          context: context,
          builder: (_) => Dialog(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: _AddToShelfSheet(info: info),
            ),
          ),
        );
  return result ?? false;
}

class _AddToShelfSheet extends ConsumerStatefulWidget {
  const _AddToShelfSheet({required this.info});

  final BookInfo info;

  @override
  ConsumerState<_AddToShelfSheet> createState() => _AddToShelfSheetState();
}

class _AddToShelfSheetState extends ConsumerState<_AddToShelfSheet> {
  double? _rating;
  bool _favorite = false;
  BookStatus _status = BookStatus.want;
  bool _saving = false;

  Future<void> _add() async {
    if (_saving) return;
    final status = _status;
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      final actions = ref.read(bookActionsProvider);
      final book = await actions.add(
        widget.info,
        status,
        rating: _rating,
        favorite: _favorite,
      );
      HapticFeedback.mediumImpact();
      showAppSnackBar(
        l10n.addedToShelf(book.title, statusLabel(l10n, status)),
        actionLabel: l10n.undo,
        onAction: () => actions.delete(book),
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        showAppSnackBar(l10n.saveError);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final info = widget.info;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              BookCover(
                title: info.title,
                coverUrl: info.coverUrl,
                author: info.authors.firstOrNull,
                width: 48,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      info.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    if (info.authors.isNotEmpty)
                      Text(
                        info.authorsLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(l10n.addToShelfTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          RadioGroup<BookStatus>(
            groupValue: _status,
            onChanged: (v) {
              if (v != null && !_saving) setState(() => _status = v);
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (status, icon) in [
                  (BookStatus.want, Icons.bookmark_add_outlined),
                  (BookStatus.reading, Icons.auto_stories_outlined),
                  (BookStatus.read, Icons.task_alt_rounded),
                ]) ...[
                  _ShelfChoice(
                    status: status,
                    icon: icon,
                    selected: _status == status,
                    onTap: _saving
                        ? null
                        : () => setState(() => _status = status),
                  ),
                  const SizedBox(height: 8),
                ],
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(l10n.addOptional, style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          Row(
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: StarRating(
                    rating: _rating,
                    size: 36,
                    onChanged: (v) =>
                        setState(() => _rating = _rating == v ? null : v),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              HeartButton(
                favorite: _favorite,
                onChanged: (v) => setState(() => _favorite = v),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: _saving ? null : _add,
            icon: _saving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.add_rounded),
            label: Text(l10n.addConfirm),
          ),
        ],
      ),
    );
  }
}

/// One shelf to pick in the add sheet: a big row with a radio mark.
/// The picked one is filled; nothing is saved until "Add".
class _ShelfChoice extends StatelessWidget {
  const _ShelfChoice({
    required this.status,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final BookStatus status;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final fg = selected ? scheme.onSecondaryContainer : scheme.onSurface;
    // One node for screen readers: "Reading, radio button, selected".
    return MergeSemantics(
      child: AnimatedContainer(
        duration: motion(context, kShort),
        decoration: BoxDecoration(
          color: selected ? scheme.secondaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: selected ? scheme.secondary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 20, end: 8),
                child: Row(
                  children: [
                    Icon(icon, color: fg),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        statusLabel(l10n, status),
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: fg),
                      ),
                    ),
                    Radio<BookStatus>(value: status, enabled: onTap != null),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ManualAddDialog extends StatefulWidget {
  const _ManualAddDialog({required this.initialTitle});

  final String initialTitle;

  @override
  State<_ManualAddDialog> createState() => _ManualAddDialogState();
}

class _ManualAddDialogState extends State<_ManualAddDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.initialTitle);
  final _author = TextEditingController();
  final _pages = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    _pages.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final author = _author.text.trim();
    Navigator.of(context).pop(
      BookInfo(
        source: BookSource.manual,
        title: _title.text.trim(),
        authors: author.isEmpty ? const [] : [author],
        pageCount: int.tryParse(_pages.text.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.addManuallyTitle),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _title,
              autofocus: true,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.fieldTitle,
                border: const OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v ?? '').trim().isEmpty ? l10n.validationTitle : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _author,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.fieldAuthorOptional,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _pages,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onFieldSubmitted: (_) => _save(),
              decoration: InputDecoration(
                labelText: l10n.fieldPagesOptional,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.next)),
      ],
    );
  }
}
