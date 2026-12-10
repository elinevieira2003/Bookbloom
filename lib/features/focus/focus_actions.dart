import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/data/data_providers.dart';
import '../books/book.dart';
import '../books/book_actions.dart';
import 'focus_session.dart';
import 'focus_session_notifier.dart';

/// What finishing a timer produced.
typedef FinishResult = ({FocusSession session, Book? book});

/// Finishing a focus timer (spec §8.4): saves the session (the garden
/// plant), moves the book's bookmark, posts "read for N min" to the feed for
/// members, and stops the timer. The garden and shelves reload once.
class FocusActions {
  FocusActions(this._ref);

  final Ref _ref;

  Future<FinishResult> finish(RunningFocus run, {required int endPage}) async {
    final now = _ref.read(clockProvider)();
    final elapsed = run.elapsed(now);
    final session = await _ref
        .read(sessionRepositoryProvider)
        .addSession(
          FocusSession(
            id: '',
            bookId: run.bookId,
            bookTitle: run.bookTitle,
            startPage: run.startPage,
            endPage: endPage,
            minutes: elapsed.inMinutes,
            plantType: run.plant,
            plantStage: run.stage(now),
            startedAt: run.startedAt,
            endedAt: now,
          ),
        );
    _ref.read(focusSessionProvider.notifier).clear();
    _ref.read(sessionsRefreshProvider.notifier).bump();

    if (session.minutes > 0) {
      try {
        await _ref
            .read(profileRepositoryProvider)
            .addFocusMinutes(_ref.read(currentUidProvider), session.minutes);
        _ref.read(profileRefreshProvider.notifier).bump();
      } catch (_) {
        // Only the public total; the session itself is saved.
      }
    }

    final actions = _ref.read(bookActionsProvider);
    var book = await _ref.read(bookRepositoryProvider).getBook(run.bookId);
    if (book != null && book.currentPage != endPage) {
      book = await actions.setCurrentPage(book, endPage);
    }
    await actions.postSession(
      bookTitle: run.bookTitle,
      bookCoverUrl: book?.info.coverUrl,
      minutes: session.minutes,
    );
    return (session: session, book: book);
  }
}

final focusActionsProvider = Provider<FocusActions>(FocusActions.new);
