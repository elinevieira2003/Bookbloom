import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/breakpoints.dart';
import '../../core/utils/motion.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/messenger.dart';
import '../../l10n/generated/app_localizations.dart';
import '../books/book.dart';
import '../books/book_actions.dart';
import '../help/tour/tour_anchor.dart';
import 'focus_actions.dart';
import 'focus_running_view.dart';
import 'focus_session_notifier.dart';
import 'focus_setup.dart';
import 'garden_view.dart';

/// Focus (spec §8.4): Timer and My garden. Side by side on wide screens.
class FocusScreen extends ConsumerStatefulWidget {
  const FocusScreen({super.key, this.bookId});

  /// Preselected book, from `/focus?book=id`.
  final String? bookId;

  @override
  ConsumerState<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends ConsumerState<FocusScreen> {
  int _tab = 0;
  String? _newPlantId;
  bool _saving = false;

  @override
  void didUpdateWidget(FocusScreen old) {
    super.didUpdateWidget(old);
    if (widget.bookId != null && widget.bookId != old.bookId) _tab = 0;
  }

  Future<void> _finish(RunningFocus run) async {
    final l10n = AppLocalizations.of(context);
    final endPage = await showDialog<int>(
      context: context,
      builder: (_) =>
          FinishDialog(startPage: run.startPage, pageCount: run.pageCount),
    );
    if (endPage == null || !mounted) return;
    setState(() => _saving = true);
    try {
      final result = await ref
          .read(focusActionsProvider)
          .finish(run, endPage: endPage);
      HapticFeedback.lightImpact();
      showAppSnackBar(l10n.focusPlanted);
      if (!mounted) return;
      setState(() {
        _newPlantId = result.session.id;
        _tab = 1;
      });
      final book = result.book;
      final total = book?.pageCount;
      if (book != null &&
          total != null &&
          endPage >= total &&
          book.status != BookStatus.read) {
        await _offerMarkRead(book);
      }
    } catch (_) {
      showAppSnackBar(l10n.saveError);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _offerMarkRead(Book book) async {
    final l10n = AppLocalizations.of(context);
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.celebration_rounded),
        title: Text(l10n.focusMarkReadTitle),
        content: Text(l10n.focusMarkReadMessage(book.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.focusNotNow),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.focusMarkRead),
          ),
        ],
      ),
    );
    if (yes != true) return;
    try {
      await ref.read(bookActionsProvider).changeStatus(book, BookStatus.read);
    } catch (_) {
      showAppSnackBar(l10n.saveError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final run = ref.watch(focusSessionProvider);
    final wide = windowSizeOf(context) == WindowSize.expanded;

    final Widget timer = _saving
        ? const Center(child: CircularProgressIndicator())
        : run != null
        ? FocusRunningView(run: run, onFinish: () => _finish(run))
        : FocusSetup(preselectedBookId: widget.bookId);
    final garden = GardenView(
      newPlantId: _newPlantId,
      onStartSession: () => setState(() => _tab = 0),
    );

    return AppScaffold(
      title: l10n.navFocus,
      helpSection: 'focus',
      showFocusPill: false,
      body: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _Pane(title: l10n.focusTimerTab, child: timer),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: TourAnchor(
                    id: 'focus.garden',
                    child: _Pane(title: l10n.focusGardenTab, child: garden),
                  ),
                ),
              ],
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: TourAnchor(
                    id: 'focus.garden',
                    child: SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<int>(
                        showSelectedIcon: false,
                        segments: [
                          ButtonSegment(
                            value: 0,
                            icon: const Icon(Icons.timer_outlined),
                            label: Text(l10n.focusTimerTab),
                          ),
                          ButtonSegment(
                            value: 1,
                            icon: const Icon(Icons.yard_outlined),
                            label: Text(l10n.focusGardenTab),
                          ),
                        ],
                        selected: {_tab},
                        onSelectionChanged: (s) =>
                            setState(() => _tab = s.first),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: motion(context, kMedium),
                    child: KeyedSubtree(
                      key: ValueKey(_tab),
                      child: _tab == 0 ? timer : garden,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _Pane extends StatelessWidget {
  const _Pane({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 0),
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        Expanded(child: child),
      ],
    );
  }
}

/// "Which page did you stop on?" (spec §8.4): prefilled with the starting
/// page; at least the starting page, at most the book's page count.
class FinishDialog extends StatefulWidget {
  const FinishDialog({super.key, required this.startPage, this.pageCount});

  final int startPage;
  final int? pageCount;

  @override
  State<FinishDialog> createState() => _FinishDialogState();
}

class _FinishDialogState extends State<FinishDialog> {
  late final _c = TextEditingController(text: '${widget.startPage}');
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
    final total = widget.pageCount;
    return AlertDialog(
      title: Text(l10n.focusFinishTitle),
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
            if (n < widget.startPage) {
              return l10n.validationPageMin(widget.startPage);
            }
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
