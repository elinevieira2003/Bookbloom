import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/data/data_providers.dart';
import '../../core/utils/motion.dart';
import '../../core/widgets/messenger.dart';
import '../../l10n/generated/app_localizations.dart';

/// Follow / Following toggle (spec §8.5). Unfollowing shows Undo instead of
/// asking "Are you sure?" (spec §10.4). The feed reloads once after a change.
class FollowButton extends ConsumerStatefulWidget {
  const FollowButton({
    super.key,
    required this.uid,
    required this.name,
    required this.initiallyFollowing,
    this.compact = false,
    this.followLabel,
  });

  final String uid;
  final String name;
  final bool initiallyFollowing;
  final bool compact;

  /// Text of the button when not following yet (default "Follow").
  final String? followLabel;

  @override
  ConsumerState<FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends ConsumerState<FollowButton> {
  late bool _following = widget.initiallyFollowing;
  bool _busy = false;

  @override
  void didUpdateWidget(FollowButton old) {
    super.didUpdateWidget(old);
    if (old.initiallyFollowing != widget.initiallyFollowing ||
        old.uid != widget.uid) {
      _following = widget.initiallyFollowing;
    }
  }

  Future<void> _set(bool follow, {bool offerUndo = true}) async {
    final l10n = AppLocalizations.of(context);
    final repo = ref.read(followRepositoryProvider);
    final refresh = ref.read(friendsRefreshProvider.notifier);
    setState(() {
      _busy = true;
      _following = follow;
    });
    try {
      if (follow) {
        await repo.follow(widget.uid);
      } else {
        await repo.unfollow(widget.uid);
      }
      HapticFeedback.selectionClick();
      refresh.bump();
      if (follow) {
        showAppSnackBar(l10n.followedMessage(widget.name));
      } else if (offerUndo) {
        showAppSnackBar(
          l10n.unfollowedMessage(widget.name),
          actionLabel: l10n.undo,
          onAction: () async {
            await repo.follow(widget.uid);
            refresh.bump();
            if (mounted) setState(() => _following = true);
          },
        );
      }
    } catch (_) {
      if (mounted) setState(() => _following = !follow);
      showAppSnackBar(l10n.saveError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final size = widget.compact ? const Size(0, 40) : const Size(140, 48);
    final Widget button = _following
        ? OutlinedButton.icon(
            key: const ValueKey('following'),
            style: OutlinedButton.styleFrom(minimumSize: size),
            onPressed: _busy ? null : () => _set(false),
            icon: const Icon(Icons.check_rounded),
            label: Text(l10n.followingButton),
          )
        : FilledButton.icon(
            key: const ValueKey('follow'),
            style: FilledButton.styleFrom(minimumSize: size),
            onPressed: _busy ? null : () => _set(true),
            icon: const Icon(Icons.person_add_alt_1_rounded),
            label: Text(widget.followLabel ?? l10n.follow),
          );
    return AnimatedSwitcher(
      duration: motion(context, kShort),
      transitionBuilder: (child, a) => ScaleTransition(
        scale: Tween(begin: 0.9, end: 1.0).animate(a),
        child: FadeTransition(opacity: a, child: child),
      ),
      child: button,
    );
  }
}
