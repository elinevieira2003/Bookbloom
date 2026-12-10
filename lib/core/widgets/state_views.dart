import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// Friendly empty list: illustration/icon, short text and a next step.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.message,
    this.icon = Icons.auto_stories_rounded,
    this.illustration,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final IconData icon;

  /// Optional drawing shown instead of [icon].
  final Widget? illustration;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _CenteredScroll(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            illustration ??
                Icon(icon, size: 64, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge,
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Friendly error with a Retry button. Never shows raw error text.
class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.onRetry, this.message});

  final VoidCallback onRetry;

  /// Defaults to a general "couldn't load" sentence.
  final String? message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return _CenteredScroll(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 56,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(
              message ?? l10n.loadError,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}

/// Loading placeholder in the shelf style: a plank with soft book shapes
/// that gently shimmer (no bare spinner, spec §7.4). Respects reduce-motion.
class LoadingSkeleton extends StatefulWidget {
  const LoadingSkeleton({super.key, this.shelves = 2});

  final int shelves;

  @override
  State<LoadingSkeleton> createState() => _LoadingSkeletonState();
}

class _LoadingSkeletonState extends State<LoadingSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    const heights = [0.9, 0.82, 1.0, 0.86, 0.94, 0.88];
    const widths = [34.0, 28.0, 44.0, 30.0, 38.0, 32.0];
    return Semantics(
      label: l10n.loadingLabel,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final book = Color.lerp(
              scheme.surfaceContainerHighest,
              scheme.surfaceContainerHigh,
              _c.value,
            )!;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var s = 0; s < widget.shelves; s++)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: 120,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              for (var i = 0; i < heights.length; i++)
                                Container(
                                  width: widths[i],
                                  height: 120 * heights[i],
                                  margin: const EdgeInsetsDirectional.only(
                                    end: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: book,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Container(
                          height: 10,
                          decoration: BoxDecoration(
                            color: scheme.outlineVariant,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Centers [child] and lets it scroll when the space is too short (small
/// phones, large text, the keyboard open), instead of overflowing.
class _CenteredScroll extends StatelessWidget {
  const _CenteredScroll({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        if (!c.hasBoundedHeight) return Center(child: child);
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: c.maxHeight,
              minWidth: c.hasBoundedWidth ? c.maxWidth : 0,
            ),
            child: Center(child: child),
          ),
        );
      },
    );
  }
}
