import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/fallback_localizations.dart';
import '../../core/data/data_providers.dart';
import '../../core/utils/breakpoints.dart';
import '../../core/utils/relative_time.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/data_future_builder.dart';
import '../../core/widgets/state_views.dart';
import '../../core/widgets/user_avatar.dart';
import '../../l10n/generated/app_localizations.dart';
import '../auth/auth_providers.dart';
import '../auth/guest_card.dart';
import '../books/book_cover.dart';
import '../books/rating_widgets.dart';
import '../focus/focus_session_notifier.dart';
import '../help/tour/tour_anchor.dart';
import '../profile/user_profile.dart';
import '../settings/settings_notifier.dart';
import 'follow_repository.dart';
import 'activity.dart';
import 'follow_button.dart';

/// Friends (spec §8.6): find friends, who you follow, and the activity feed.
/// Guests see why they need an account.
class FriendsScreen extends ConsumerWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isGuest = ref.watch(authStateProvider).value?.isGuest ?? true;
    return AppScaffold(
      title: l10n.navFriends,
      helpSection: 'friends',
      body: isGuest
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TourAnchor(
                  id: 'friends.main',
                  child: GuestAccountCard(
                    title: l10n.friendsGuestTitle,
                    message: l10n.friendsGuestBody,
                  ),
                ),
              ],
            )
          : const _FriendsBody(),
    );
  }
}

class _FriendsBody extends ConsumerStatefulWidget {
  const _FriendsBody();

  @override
  ConsumerState<_FriendsBody> createState() => _FriendsBodyState();
}

class _FriendsBodyState extends ConsumerState<_FriendsBody> {
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  Timer? _debounce;
  String _query = '';
  Future<_SearchResult>? _results;

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _onChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () => _run(text));
  }

  void _run(String text) {
    final q = text.trim();
    setState(() {
      _query = q;
      _results = q.isEmpty ? null : _find(q);
    });
  }

  Future<_SearchResult> _find(String q) async {
    final people = await ref.read(profileRepositoryProvider).search(q);
    final following = await ref.read(followRepositoryProvider).followingIds();
    return (people: people, following: following.toSet());
  }

  Future<void> _refresh() async {
    ref.read(friendsRefreshProvider.notifier).bump();
    if (_query.isNotEmpty) _run(_query);
    await Future<void>.delayed(const Duration(milliseconds: 400));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final wide = windowSizeOf(context) == WindowSize.expanded;

    final find = <Widget>[
      TourAnchor(
        id: 'friends.main',
        child: TextField(
          controller: _search,
          focusNode: _searchFocus,
          onChanged: _onChanged,
          onSubmitted: _run,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.person_search_rounded),
            hintText: l10n.friendsSearchHint,
            border: const OutlineInputBorder(),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    tooltip: l10n.clearSearch,
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () {
                      _search.clear();
                      _run('');
                    },
                  ),
          ),
        ),
      ),
      if (_results != null)
        _SearchResults(future: _results!, onRetry: () => _run(_query)),
      const SizedBox(height: 8),
      const _Connections(),
    ];
    final feedHeader = Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(
        l10n.friendsFeedTitle,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
    final feed = _Feed(onFindFriends: () => _searchFocus.requestFocus());

    if (wide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: ListView(padding: const EdgeInsets.all(24), children: find),
          ),
          Expanded(
            flex: 3,
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 24, 32),
                children: [feedHeader, feed],
              ),
            ),
          ),
        ],
      );
    }
    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [...find, feedHeader, feed],
      ),
    );
  }
}

typedef _SearchResult = ({List<UserProfile> people, Set<String> following});

class _SearchResults extends ConsumerWidget {
  const _SearchResults({required this.future, required this.onRetry});

  final Future<_SearchResult> future;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final me = ref.watch(currentUidProvider);
    return FutureBuilder<_SearchResult>(
      future: future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: LinearProgressIndicator(),
          );
        }
        if (snap.hasError) return ErrorState(onRetry: onRetry);
        final r = snap.data!;
        if (r.people.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              l10n.friendsNoResults,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          );
        }
        return Column(
          children: [
            for (final p in r.people)
              _PersonTile(
                profile: p,
                trailing: p.uid == me
                    ? Text(l10n.friendsYou)
                    : FollowButton(
                        uid: p.uid,
                        name: p.publicName,
                        initiallyFollowing: r.following.contains(p.uid),
                        compact: true,
                      ),
              ),
          ],
        );
      },
    );
  }
}

class _PersonTile extends StatelessWidget {
  const _PersonTile({required this.profile, this.trailing, this.subtitle});

  final UserProfile profile;
  final Widget? trailing;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: NameAvatar(
        name: profile.username ?? profile.displayName,
        photoUrl: profile.photoUrl,
      ),
      title: Text(
        profile.publicName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: trailing,
      onTap: profile.username == null
          ? null
          : () => context.push('/u/${profile.username}'),
    );
  }
}

typedef _NewFollower = ({UserProfile profile, DateTime? at});
typedef _People = ({
  List<UserProfile> following,
  List<_NewFollower> followers,
  Set<String> followingIds,
  List<_NewFollower> unseen,
});

/// "New followers" notices, then "Following (n)" and "Followers (n)".
/// Each opens a list; followers can be followed back.
class _Connections extends ConsumerWidget {
  const _Connections();

  static String _seenKey(String uid) => 'followers.seenAt.$uid';
  static String _fixedKey(String uid) => 'followers.backfilled.$uid';

  Future<_People> _load(WidgetRef ref) async {
    final uid = ref.read(currentUidProvider);
    final prefs = ref.read(sharedPreferencesProvider);
    final follows = ref.read(followRepositoryProvider);
    final profiles = ref.read(profileRepositoryProvider);

    // Once per device: older follows get their follower document.
    if (!(prefs.getBool(_fixedKey(uid)) ?? false)) {
      try {
        await follows.addMissingFollowerDocs();
        await prefs.setBool(_fixedKey(uid), true);
      } catch (_) {
        // Try again next time (e.g. the new rules aren't published yet).
      }
    }

    final ids = await follows.followingIds();
    var followers = const <Follower>[];
    try {
      followers = await follows.followers();
    } catch (_) {
      // Without the new rules the list can't be read yet: show it empty.
    }
    final following = await Future.wait(ids.map(profiles.getProfile));
    final followerProfiles = await Future.wait(
      followers.map((f) => profiles.getProfile(f.uid)),
    );
    final list = <_NewFollower>[
      for (var i = 0; i < followers.length; i++)
        if (followerProfiles[i] != null)
          (profile: followerProfiles[i]!, at: followers[i].followedAt),
    ];
    final seenMs = prefs.getInt(_seenKey(uid));
    final seen = seenMs == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(seenMs);
    return (
      following: following.whereType<UserProfile>().toList(),
      followers: list,
      followingIds: ids.toSet(),
      unseen: [
        for (final f in list)
          if (f.at != null && (seen == null || f.at!.isAfter(seen))) f,
      ],
    );
  }

  Future<void> _markSeen(WidgetRef ref) async {
    final uid = ref.read(currentUidProvider);
    await ref
        .read(sharedPreferencesProvider)
        .setInt(
          _seenKey(uid),
          ref.read(clockProvider)().millisecondsSinceEpoch,
        );
    ref.read(friendsRefreshProvider.notifier).bump();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return DataFutureBuilder<_People>(
      load: () => _load(ref),
      refresh: friendsRefreshProvider,
      loading: (_) => const SizedBox(height: 112),
      builder: (context, d) {
        final now = ref.read(clockProvider)();
        final locale = intlLocaleOf(context);
        String? when(DateTime? at) =>
            at == null ? null : relativeTime(l10n, at, now, locale);
        Widget followBack(UserProfile p) => FollowButton(
          uid: p.uid,
          name: p.publicName,
          initiallyFollowing: d.followingIds.contains(p.uid),
          followLabel: l10n.followBack,
          compact: true,
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (d.unseen.isNotEmpty) ...[
              Card(
                key: const ValueKey('new-followers'),
                margin: EdgeInsets.zero,
                color: theme.colorScheme.secondaryContainer,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.notifications_active_rounded,
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n.newFollowersTitle,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.onSecondaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                      for (final f in d.unseen.take(5))
                        _PersonTile(
                          profile: f.profile,
                          subtitle: l10n.followedYouWhen(when(f.at) ?? ''),
                          trailing: followBack(f.profile),
                        ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                          onPressed: () => _markSeen(ref),
                          child: Text(l10n.newFollowersSeen),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
            Card(
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.people_rounded),
                    title: Text(l10n.friendsFollowingCount(d.following.length)),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _showPeople(
                      context,
                      empty: l10n.friendsFollowingEmpty,
                      tiles: [
                        for (final p in d.following)
                          _PersonTile(
                            profile: p,
                            trailing: FollowButton(
                              uid: p.uid,
                              name: p.publicName,
                              initiallyFollowing: true,
                              compact: true,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Badge(
                      isLabelVisible: d.unseen.isNotEmpty,
                      label: Text('${d.unseen.length}'),
                      child: const Icon(Icons.favorite_border_rounded),
                    ),
                    title: Text(l10n.friendsFollowersCount(d.followers.length)),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      if (d.unseen.isNotEmpty) _markSeen(ref);
                      _showPeople(
                        context,
                        empty: l10n.friendsFollowersEmpty,
                        tiles: [
                          for (final f in d.followers)
                            _PersonTile(
                              profile: f.profile,
                              subtitle: when(f.at),
                              trailing: followBack(f.profile),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  static void _showPeople(
    BuildContext context, {
    required String empty,
    required List<Widget> tiles,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.7,
          ),
          child: tiles.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    empty,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                )
              : ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: tiles,
                ),
        ),
      ),
    );
  }
}

typedef _FeedData = ({int following, List<Activity> activities});

class _Feed extends ConsumerWidget {
  const _Feed({required this.onFindFriends});

  final VoidCallback onFindFriends;

  Future<_FeedData> _load(WidgetRef ref) async {
    final ids = await ref.read(followRepositoryProvider).followingIds();
    final activities = await ref.read(activityRepositoryProvider).feed(ids);
    return (following: ids.length, activities: activities);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return DataFutureBuilder<_FeedData>(
      load: () => _load(ref),
      refresh: friendsRefreshProvider,
      loading: (_) => const _FeedSkeleton(),
      builder: (context, d) {
        if (d.activities.isEmpty) {
          return d.following == 0
              ? EmptyState(
                  icon: Icons.people_alt_rounded,
                  message: l10n.friendsFeedEmpty,
                  actionLabel: l10n.friendsFind,
                  onAction: onFindFriends,
                )
              : EmptyState(
                  icon: Icons.local_cafe_rounded,
                  message: l10n.friendsFeedQuiet,
                );
        }
        final now = ref.read(clockProvider)();
        return Column(
          children: [
            for (final a in d.activities)
              _ActivityRow(key: ValueKey(a.id), activity: a, now: now),
          ],
        );
      },
    );
  }
}

class _FeedSkeleton extends StatelessWidget {
  const _FeedSkeleton();

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Column(
      children: [
        for (var i = 0; i < 4; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                CircleAvatar(radius: 20, backgroundColor: c),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 32,
                    decoration: BoxDecoration(
                      color: c,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// "**Ana** finished *Dune* ★★★★½ · 2 h ago". Tap → Ana's profile.
class _ActivityRow extends StatelessWidget {
  const _ActivityRow({super.key, required this.activity, required this.now});

  final Activity activity;
  final DateTime now;

  static const _n = '\u0001';
  static const _t = '\u0002';

  String _sentence(AppLocalizations l10n, String name, String title) =>
      switch (activity.type) {
        ActivityType.started => l10n.activityStarted(name, title),
        ActivityType.finished => l10n.activityFinished(name, title),
        ActivityType.favorited => l10n.activityFavorited(name, title),
        ActivityType.rated => l10n.activityRated(name, title),
        ActivityType.session => l10n.activitySession(
          name,
          title,
          activity.minutes ?? 0,
        ),
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final a = activity;
    // Build the sentence with markers, then style the name and the title.
    final template = _sentence(l10n, _n, _t);
    final spans = <InlineSpan>[];
    final buf = StringBuffer();
    void flush() {
      if (buf.isNotEmpty) spans.add(TextSpan(text: buf.toString()));
      buf.clear();
    }

    for (final ch in template.split('')) {
      if (ch == _n) {
        flush();
        spans.add(
          TextSpan(
            text: a.actorUsername != null ? '@${a.actorUsername}' : a.actorName,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        );
      } else if (ch == _t) {
        flush();
        spans.add(
          TextSpan(
            text: a.bookTitle,
            style: const TextStyle(fontStyle: FontStyle.italic),
          ),
        );
      } else {
        buf.write(ch);
      }
    }
    flush();
    final when = relativeTime(l10n, a.createdAt, now, intlLocaleOf(context));
    final showStars =
        a.rating != null &&
        (a.type == ActivityType.rated || a.type == ActivityType.finished);

    return MergeSemantics(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: a.actorUsername == null
            ? null
            : () => context.push('/u/${a.actorUsername}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NameAvatar(name: a.actorUsername ?? a.actorName),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(children: spans),
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 2),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        if (showStars)
                          StarsDisplay(rating: a.rating!, size: 14),
                        Text(
                          when,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              BookCover(
                title: a.bookTitle,
                coverUrl: a.bookCoverUrl,
                width: 32,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
