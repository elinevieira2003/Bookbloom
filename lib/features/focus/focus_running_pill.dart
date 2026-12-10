import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/breakpoints.dart';
import '../../l10n/generated/app_localizations.dart';
import 'focus_session_notifier.dart';

/// Small "Focus running" pill in the app bar of the other tabs while a timer
/// runs; tapping it goes back to Focus (spec §8.4).
class FocusRunningPill extends ConsumerWidget {
  const FocusRunningPill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final run = ref.watch(focusSessionProvider);
    if (run == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final label = run.isPaused ? l10n.focusPaused : l10n.focusRunningPill;
    final icon = Icon(run.isPaused ? Icons.pause_rounded : Icons.spa_rounded);
    void go() => context.go('/focus');

    if (windowSizeOf(context) == WindowSize.compact) {
      return IconButton.filledTonal(
        tooltip: '$label. ${l10n.focusRunningTooltip}',
        onPressed: go,
        icon: icon,
      );
    }
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 4),
      child: Tooltip(
        message: l10n.focusRunningTooltip,
        child: FilledButton.tonalIcon(
          onPressed: go,
          icon: icon,
          label: Text(label),
        ),
      ),
    );
  }
}
