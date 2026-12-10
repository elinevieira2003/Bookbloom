import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/palette.dart';
import '../../core/utils/breakpoints.dart';
import '../../l10n/generated/app_localizations.dart';
import '../books/book.dart';
import 'book_spine.dart';
import 'spine_painter.dart';
import 'spine_style.dart';

const double kShelfHeight = 150;
const double _plankHeight = 14;

/// One shelf: title + count + "See all", books standing on a wooden plank.
/// Scrolls sideways on phones; wraps onto more planks on wide screens.
class ShelfWidget extends StatelessWidget {
  const ShelfWidget({
    super.key,
    required this.status,
    required this.books,
    required this.onAddBook,
  });

  final BookStatus status;
  final List<Book> books;
  final VoidCallback onAddBook;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final wide = windowSizeOf(context) != WindowSize.compact;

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
                TextButton(
                  onPressed: () => context.push('/shelves/${status.name}'),
                  child: Text(l10n.seeAll),
                ),
            ],
          ),
          const SizedBox(height: 8),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            alignment: AlignmentDirectional.topStart,
            child: books.isEmpty
                ? _EmptyShelf(status: status, onAddBook: onAddBook)
                : wide
                ? _WrappedShelf(books: books)
                : _ScrollingShelf(books: books),
          ),
        ],
      ),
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
  const _ScrollingShelf({required this.books});

  final List<Book> books;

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
              alignment: Alignment.bottomCenter,
              child: BookSpine(book: books[i], shelfHeight: kShelfHeight),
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
  const _WrappedShelf({required this.books});

  final List<Book> books;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxRow = constraints.maxWidth - 16;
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
                        BookSpine(book: b, shelfHeight: kShelfHeight),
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
