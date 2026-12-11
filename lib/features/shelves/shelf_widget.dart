import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/palette.dart';
import '../../core/utils/motion.dart';
import '../../core/utils/breakpoints.dart';
import '../../l10n/generated/app_localizations.dart';
import '../books/book.dart';
import 'book_spine.dart';
import 'shelf_reorder.dart';
import 'spine_painter.dart';
import 'spine_style.dart';

const double kShelfHeight = 150;
const double _plankHeight = 14;

/// One shelf: title + count + "See all", books standing on a wooden plank.
/// Scrolls sideways on phones; wraps onto more planks on wide screens.
/// Books can be dragged to a new place on the same shelf: long-press on
/// phones, a plain drag with a mouse. Screen readers get "Move left/right".
class ShelfWidget extends ConsumerStatefulWidget {
  const ShelfWidget({
    super.key,
    required this.status,
    required this.books,
    required this.onAddBook,
  });

  final BookStatus status;

  /// Already in shelf order (see [sortForShelf]).
  final List<Book> books;
  final VoidCallback onAddBook;

  @override
  ConsumerState<ShelfWidget> createState() => _ShelfWidgetState();
}

class _ShelfWidgetState extends ConsumerState<ShelfWidget> {
  late List<Book> _books = widget.books;

  @override
  void didUpdateWidget(ShelfWidget old) {
    super.didUpdateWidget(old);
    if (!identical(old.books, widget.books)) _books = widget.books;
  }

  void _moveTo(Book book, int index) {
    final from = _books.indexWhere((b) => b.id == book.id);
    if (from < 0 || from == index) return;
    saveShelfOrder(
      ref: ref,
      l10n: AppLocalizations.of(context),
      before: _books,
      after: moveInShelf(_books, book, index),
      apply: (books) {
        if (mounted) setState(() => _books = books);
      },
    );
  }

  Widget _spine(Book book, {required bool longPress}) {
    final l10n = AppLocalizations.of(context);
    final i = _books.indexWhere((b) => b.id == book.id);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    // "Left" means earlier on the shelf, except in right-to-left languages.
    final leftIndex = rtl ? i + 1 : i - 1;
    final rightIndex = rtl ? i - 1 : i + 1;
    bool ok(int j) => j >= 0 && j < _books.length;
    return _DraggableSpine(
      book: book,
      index: i,
      indexOf: (b) => _books.indexWhere((x) => x.id == b.id),
      longPress: longPress,
      onDrop: (dragged) => _moveTo(dragged, i),
      customActions: {
        if (ok(leftIndex))
          CustomSemanticsAction(label: l10n.moveLeft): () =>
              _moveTo(book, leftIndex),
        if (ok(rightIndex))
          CustomSemanticsAction(label: l10n.moveRight): () =>
              _moveTo(book, rightIndex),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final wide = windowSizeOf(context) != WindowSize.compact;
    final books = _books;
    final status = widget.status;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      statusLabel(l10n, status),
                      style: theme.textTheme.titleLarge,
                    ),
                    Text(
                      l10n.bookCount(books.length),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (books.isNotEmpty)
                // Flexible: "See all" is long in some languages (Polish,
                // Tamil) and may wrap at large text sizes.
                Flexible(
                  child: TextButton(
                    onPressed: () => context.push('/shelves/${status.name}'),
                    child: Text(l10n.seeAll, textAlign: TextAlign.end),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            alignment: AlignmentDirectional.topStart,
            child: books.isEmpty
                ? _EmptyShelf(status: status, onAddBook: widget.onAddBook)
                : wide
                // Wide screens: no sideways scrolling, so a plain drag works.
                ? _WrappedShelf(
                    books: books,
                    spine: (b) => _spine(b, longPress: false),
                  )
                // Phones: the shelf scrolls sideways, so drag on long-press.
                : _ScrollingShelf(
                    books: books,
                    spine: (b) => _spine(b, longPress: true),
                  ),
          ),
        ],
      ),
    );
  }
}

/// A spine that can be picked up and dropped onto another spine of the same
/// shelf. While a book hovers over it, a gap with a marker opens on the side
/// where the book will land.
class _DraggableSpine extends StatelessWidget {
  const _DraggableSpine({
    required this.book,
    required this.index,
    required this.indexOf,
    required this.longPress,
    required this.onDrop,
    required this.customActions,
  });

  final Book book;
  final int index;
  final int Function(Book) indexOf;
  final bool longPress;
  final ValueChanged<Book> onDrop;
  final Map<CustomSemanticsAction, VoidCallback> customActions;

  @override
  Widget build(BuildContext context) {
    final spine = BookSpine(
      key: ValueKey('spine-${book.id}'),
      book: book,
      shelfHeight: kShelfHeight,
      customActions: customActions,
    );
    final feedback = Transform.rotate(
      angle: -0.06,
      child: Material(
        color: Colors.transparent,
        elevation: 8,
        child: BookSpineArt(
          book: book,
          width: SpineStyle.widthFor(book.pageCount),
          height: kShelfHeight * book.spine.heightFactor,
        ),
      ),
    );
    final ghost = Opacity(
      opacity: 0.3,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: BookSpineArt(
          book: book,
          width: SpineStyle.widthFor(book.pageCount),
          height: kShelfHeight * book.spine.heightFactor,
        ),
      ),
    );

    final Widget draggable = longPress
        ? LongPressDraggable<Book>(
            data: book,
            delay: const Duration(milliseconds: 350),
            hapticFeedbackOnStart: true,
            feedback: feedback,
            childWhenDragging: ghost,
            child: spine,
          )
        : Draggable<Book>(
            data: book,
            feedback: feedback,
            childWhenDragging: ghost,
            child: MouseRegion(cursor: SystemMouseCursors.grab, child: spine),
          );

    return DragTarget<Book>(
      onWillAcceptWithDetails: (d) =>
          d.data.id != book.id && d.data.status == book.status,
      onAcceptWithDetails: (d) => onDrop(d.data),
      builder: (context, candidates, _) {
        final dragged = candidates.whereType<Book>().firstOrNull;
        // Coming from the start side → lands after this book, and vice versa.
        final after = dragged != null && indexOf(dragged) < index;
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _DropGap(show: dragged != null && !after),
            draggable,
            _DropGap(show: dragged != null && after),
          ],
        );
      },
    );
  }
}

class _DropGap extends StatelessWidget {
  const _DropGap({required this.show});

  final bool show;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: motion(context, kShort),
      curve: Curves.easeOut,
      width: show ? 14 : 0,
      height: kShelfHeight * 0.9,
      alignment: Alignment.center,
      child: show
          ? Container(
              width: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            )
          : null,
    );
  }
}

class _Plank extends StatelessWidget {
  const _Plank();

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return CustomPaint(
      size: const Size(double.infinity, _plankHeight),
      painter: ShelfPlankPainter(dark: dark),
    );
  }
}

class _ScrollingShelf extends StatelessWidget {
  const _ScrollingShelf({required this.books, required this.spine});

  final List<Book> books;
  final Widget Function(Book) spine;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: kShelfHeight + 8,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsetsDirectional.only(start: 8, end: 8, top: 8),
            itemCount: books.length,
            itemBuilder: (_, i) => Align(
              key: ValueKey(books[i].id),
              alignment: Alignment.bottomCenter,
              child: spine(books[i]),
            ),
          ),
        ),
        const _Plank(),
      ],
    );
  }
}

/// Wide screens: as many spines per plank as fit, then another plank.
class _WrappedShelf extends StatelessWidget {
  const _WrappedShelf({required this.books, required this.spine});

  final List<Book> books;
  final Widget Function(Book) spine;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Leave room for the drop gap that opens while dragging.
        final maxRow = constraints.maxWidth - 16 - 14;
        final rows = <List<Book>>[[]];
        var used = 0.0;
        for (final b in books) {
          final w = SpineStyle.widthFor(b.pageCount) + 4;
          if (used + w > maxRow && rows.last.isNotEmpty) {
            rows.add([]);
            used = 0;
          }
          rows.last.add(b);
          used += w;
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final row in rows) ...[
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 8, top: 8),
                child: SizedBox(
                  height: kShelfHeight,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (final b in row)
                        KeyedSubtree(key: ValueKey(b.id), child: spine(b)),
                    ],
                  ),
                ),
              ),
              const _Plank(),
              const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }
}

/// Friendly empty shelf: a tiny drawn scene, text and a button.
class _EmptyShelf extends StatelessWidget {
  const _EmptyShelf({required this.status, required this.onAddBook});

  final BookStatus status;
  final VoidCallback onAddBook;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final message = switch (status) {
      BookStatus.reading => l10n.emptyReading,
      BookStatus.want => l10n.emptyWant,
      BookStatus.read => l10n.emptyRead,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 96,
          alignment: Alignment.bottomCenter,
          child: const ExcludeSemantics(
            child: CustomPaint(
              size: Size(120, 80),
              painter: _SproutPotPainter(),
            ),
          ),
        ),
        const _Plank(),
        const SizedBox(height: 12),
        Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge,
        ),
        const SizedBox(height: 8),
        Center(
          child: OutlinedButton.icon(
            onPressed: onAddBook,
            icon: const Icon(Icons.add_rounded),
            label: Text(l10n.addBook),
          ),
        ),
      ],
    );
  }
}

/// Empty-shelf scene: a small pot with a sprout leaning on a lone book.
class _SproutPotPainter extends CustomPainter {
  const _SproutPotPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()
      ..color = BrandColors.espresso
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeJoin = StrokeJoin.round;
    // Leaning book.
    canvas.save();
    canvas.translate(size.width * 0.66, size.height);
    canvas.rotate(-0.28);
    final book = Rect.fromLTWH(0, -size.height * 0.78, 18, size.height * 0.78);
    canvas.drawRRect(
      RRect.fromRectAndRadius(book, const Radius.circular(2)),
      Paint()..color = BrandColors.sage,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(book, const Radius.circular(2)),
      ink,
    );
    canvas.restore();
    // Pot.
    final pot = Path()
      ..moveTo(size.width * 0.28, size.height * 0.62)
      ..lineTo(size.width * 0.56, size.height * 0.62)
      ..lineTo(size.width * 0.52, size.height)
      ..lineTo(size.width * 0.32, size.height)
      ..close();
    canvas.drawPath(pot, Paint()..color = BrandColors.terracotta);
    canvas.drawPath(pot, ink);
    // Sprout.
    final stem = Paint()
      ..color = BrandColors.olive
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    final cx = size.width * 0.42;
    canvas.drawLine(
      Offset(cx, size.height * 0.62),
      Offset(cx, size.height * 0.3),
      stem,
    );
    final leaf = Paint()..color = BrandColors.olive;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - 8, size.height * 0.34),
        width: 16,
        height: 8,
      ),
      leaf,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx + 8, size.height * 0.27),
        width: 16,
        height: 8,
      ),
      leaf,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
