import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/motion.dart';
import '../../l10n/generated/app_localizations.dart';
import '../books/book.dart';
import '../books/book_actions.dart';
import 'spine_painter.dart';
import 'spine_style.dart';

String statusLabel(AppLocalizations l10n, BookStatus s) => switch (s) {
  BookStatus.want => l10n.shelfWant,
  BookStatus.reading => l10n.shelfReading,
  BookStatus.read => l10n.shelfRead,
};

/// Tag shared by the spine and the book details header (pull-out Hero).
String spineHeroTag(String bookId) => 'spine-$bookId';

/// A book standing on a shelf. Tapping pulls it out into the details.
class BookSpine extends ConsumerWidget {
  const BookSpine({
    super.key,
    required this.book,
    required this.shelfHeight,
    this.customActions,
  });

  final Book book;
  final double shelfHeight;

  /// Extra screen-reader actions, e.g. "Move left" / "Move right".
  final Map<CustomSemanticsAction, VoidCallback>? customActions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final width = SpineStyle.widthFor(book.pageCount);
    final height = shelfHeight * book.spine.heightFactor;
    final landing = ref.watch(landingBookProvider) == book.id;
    final author = book.authors.isEmpty
        ? l10n.unknownAuthor
        : book.authors.first;
    final percent = book.progressPercent ?? 0;

    Widget spine = Hero(
      tag: spineHeroTag(book.id),
      child: BookSpineArt(book: book, width: width, height: height),
    );

    if (landing) {
      // The new/moved book drops gently onto the plank (spec §12).
      spine = TweenAnimationBuilder<double>(
        key: ValueKey('landing-${book.id}'),
        tween: Tween(begin: 0, end: 1),
        duration: motion(context, kLong),
        curve: Curves.easeOutBack,
        onEnd: () {
          if (ref.read(landingBookProvider) == book.id) {
            ref.read(landingBookProvider.notifier).set(null);
          }
        },
        builder: (context, t, child) => Opacity(
          opacity: t.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, -40 * (1 - t)),
            child: child,
          ),
        ),
        child: spine,
      );
    }

    return Semantics(
      button: true,
      label: l10n.spineSemantics(
        book.title,
        author,
        statusLabel(l10n, book.status),
        percent,
      ),
      excludeSemantics: true,
      customSemanticsActions: customActions,
      child: Tooltip(
        message: book.title,
        child: InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: () => context.push('/book/${book.id}'),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: spine,
          ),
        ),
      ),
    );
  }
}

/// Just the painted spine (also used in the details header).
class BookSpineArt extends StatelessWidget {
  const BookSpineArt({
    super.key,
    required this.book,
    required this.width,
    required this.height,
  });

  final Book book;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final target = book.status == BookStatus.reading
        ? (book.progressPercent ?? 0) / 100
        : null;
    final author = book.authors.isEmpty ? null : book.authors.first;
    // The ribbon length animates when progress changes (spec §12).
    return TweenAnimationBuilder<double>(
      tween: Tween(end: target ?? 0),
      duration: motion(context, kMedium),
      builder: (context, p, _) => CustomPaint(
        size: Size(width, height),
        painter: SpinePainter(
          style: book.spine,
          title: book.title,
          author: author,
          progress: target == null ? null : p,
          favorite: book.favorite,
          dim: dark,
          fontFamily: theme.textTheme.titleLarge?.fontFamily,
        ),
      ),
    );
  }
}
