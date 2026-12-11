import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/data/data_providers.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/data_future_builder.dart';
import '../../core/widgets/state_views.dart';
import '../../l10n/generated/app_localizations.dart';
import '../books/book.dart';
import '../help/tour/tour_anchor.dart';
import 'shelf_widget.dart';

/// Home: three shelves, Reading first (most used), then Want to read and
/// Read (spec §8.2). Firestore data shown with FutureBuilder (spec §7.4).
class ShelvesScreen extends ConsumerWidget {
  const ShelvesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    void addBook() => context.push('/search');

    return AppScaffold(
      title: l10n.navShelves,
      helpSection: 'shelves',
      floatingActionButton: TourAnchor(
        id: 'shelves.add',
        child: FloatingActionButton.extended(
          onPressed: addBook,
          icon: const Icon(Icons.add_rounded),
          label: Text(l10n.addBook),
        ),
      ),
      body: DataFutureBuilder<List<Book>>(
        load: () => ref.read(bookRepositoryProvider).listBooks(),
        refresh: booksRefreshProvider,
        loading: (_) =>
            const SingleChildScrollView(child: LoadingSkeleton(shelves: 3)),
        builder: (context, books) {
          List<Book> on(BookStatus s) =>
              sortForShelf(books.where((b) => b.status == s));
          return ListView(
            padding: const EdgeInsets.only(bottom: 96),
            children: [
              for (final status in const [
                BookStatus.reading,
                BookStatus.want,
                BookStatus.read,
              ])
                TourAnchor(
                  key: ValueKey(status),
                  id: status == BookStatus.reading
                      ? 'shelves.shelves'
                      : 'shelves.${status.name}',
                  child: ShelfWidget(
                    status: status,
                    books: on(status),
                    onAddBook: addBook,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
