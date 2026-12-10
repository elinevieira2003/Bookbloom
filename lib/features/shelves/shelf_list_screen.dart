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

/// "See all": every book on one shelf as a simple list (spec §8.2).
class ShelfListScreen extends ConsumerWidget {
  const ShelfListScreen({super.key, required this.status});

  final BookStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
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
            load: () async =>
                (await ref.read(bookRepositoryProvider).listBooks())
                    .where((b) => b.status == status)
                    .toList(),
            refresh: booksRefreshProvider,
            isEmpty: (books) => books.isEmpty,
            empty: (_) => EmptyState(
              message: l10n.emptyShelfGeneric,
              actionLabel: l10n.addBook,
              onAction: () => context.push('/search'),
            ),
            builder: (context, books) => ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: books.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final b = books[i];
                final percent = b.progressPercent;
                return ListTile(
                  minVerticalPadding: 12,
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
                      if (b.rating != null) StarsDisplay(rating: b.rating!),
                      if (status == BookStatus.reading && percent != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: LinearProgressIndicator(
                            value: percent / 100,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                    ],
                  ),
                  trailing: b.favorite
                      ? Icon(
                          Icons.favorite_rounded,
                          color: theme.colorScheme.error,
                          semanticLabel: l10n.favorite,
                        )
                      : null,
                  onTap: () => context.push('/book/${b.id}'),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
