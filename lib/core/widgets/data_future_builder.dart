import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:material_ui/material_ui.dart';

import 'state_views.dart';

/// The one FutureBuilder pattern for Firestore data (spec §7.4).
///
/// - The future is created in `initState`, never in `build`.
/// - A new future is created only when [refresh] (a refresh counter)
///   changes, or when the person taps Retry.
/// - Loading → [loading] (shelf-style skeleton by default),
///   error → friendly [ErrorState] with Retry,
///   empty → [empty], data → [builder].
class DataFutureBuilder<T> extends ConsumerStatefulWidget {
  const DataFutureBuilder({
    super.key,
    required this.load,
    required this.refresh,
    required this.builder,
    this.isEmpty,
    this.empty,
    this.loading,
    this.errorMessage,
  });

  /// One-shot read, e.g. `() => ref.read(bookRepositoryProvider).listBooks()`.
  final Future<T> Function() load;

  /// e.g. `booksRefreshProvider`.
  final ProviderListenable<int> refresh;
  final Widget Function(BuildContext context, T data) builder;
  final bool Function(T data)? isEmpty;
  final WidgetBuilder? empty;
  final WidgetBuilder? loading;
  final String? errorMessage;

  @override
  ConsumerState<DataFutureBuilder<T>> createState() =>
      _DataFutureBuilderState<T>();
}

class _DataFutureBuilderState<T> extends ConsumerState<DataFutureBuilder<T>> {
  late Future<T> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.load();
    ref.listenManual<int>(widget.refresh, (_, _) => _reload());
  }

  void _reload() {
    if (!mounted) return;
    final next = widget.load();
    setState(() {
      _future = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          // Keep showing old data while a refresh loads, if we have it.
          if (snapshot.hasData) {
            return widget.builder(context, snapshot.data as T);
          }
          return widget.loading?.call(context) ?? const LoadingSkeleton();
        }
        if (snapshot.hasError) {
          debugPrint('Load failed: ${snapshot.error}');
          return ErrorState(onRetry: _reload, message: widget.errorMessage);
        }
        final data = snapshot.data as T;
        if (widget.empty != null && (widget.isEmpty?.call(data) ?? false)) {
          return widget.empty!(context);
        }
        return widget.builder(context, data);
      },
    );
  }
}
