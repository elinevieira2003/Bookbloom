import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/fallback_localizations.dart';
import '../../core/data/data_providers.dart';
import '../../core/utils/breakpoints.dart';
import '../../core/utils/motion.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/data_future_builder.dart';
import '../../core/widgets/state_views.dart';
import '../../core/widgets/user_avatar.dart';
import '../../l10n/generated/app_localizations.dart';
import '../auth/auth_providers.dart';
import '../auth/guest_card.dart';
import '../books/book.dart';
import '../books/book_cover.dart';
import '../books/rating_widgets.dart';
import '../focus/focus_session_notifier.dart';
import '../friends/follow_button.dart';
import '../help/tour/tour_anchor.dart';
import 'favorites_picker.dart';
import 'user_profile.dart';

/// Reloads profiles when the profile, books, sessions or follows change.
final profileViewRefreshProvider = Provider<int>((ref) {
  final int a = ref.watch(profileRefreshProvider);
  final int b = ref.watch(booksRefreshProvider);
  final int c = ref.watch(sessionsRefreshProvider);
  final int d = ref.watch(friendsRefreshProvider);
  return a + b + c + d;
});

/// Everything one profile page shows, loaded in one go.
class ProfileData {
  const ProfileData({
    required this.uid,
    required this.isOwn,
    required this.profile,
    required this.readThisYear,
    required this.totalRead,
    required this.focusMinutes,
    required this.favorites,
    required this.recent,
    this.following = false,
    this.allBooks = const [],
    this.notFound = false,
  });

  const ProfileData.notFound()
    : uid = '',
      isOwn = false,
      profile = null,
      readThisYear = 0,
      totalRead = 0,
      focusMinutes = 0,
      favorites = const [],
      recent = const [],
      following = false,
      allBooks = const [],
      notFound = true;

  final String uid;
  final bool isOwn;
  final UserProfile? profile;
  final int readThisYear;
  final int totalRead;
  final int focusMinutes;
  final List<Book> favorites;
  final List<Book> recent;
  final bool following;

  /// Own profile only: the books to pick favorites from.
  final List<Book> allBooks;
  final bool notFound;
}

/// Profile tab: your own profile (spec §8.5).
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.navProfile,
      helpSection: 'profile',
      body: const ProfileView(),
    );
  }
}

/// Someone's public profile: `/u/:username`.
class PublicProfileScreen extends StatelessWidget {
  const PublicProfileScreen({super.key, required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: '@$username',
      helpSection: 'profile',
      body: ProfileView(username: username),
    );
  }
}

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key, this.username});

  /// null = the signed-in person.
  final String? username;

  Future<ProfileData> _load(WidgetRef ref) async {
    final profiles = ref.read(profileRepositoryProvider);
    final me = ref.read(currentUidProvider);
    final now = ref.read(clockProvider)();

    var uid = me;
    UserProfile? profile;
    if (username != null) {
      profile = await profiles.findByUsername(username!);
      if (profile == null) return const ProfileData.notFound();
      uid = profile.uid;
    } else {
      profile = await profiles.getProfile(me);
    }
    final isOwn = uid == me;

    final counts = profiles.readCounts(uid, now: now);
    final recent = profiles.recentlyRead(uid);
    final favorites = profile == null
        ? Future.value(const <Book>[])
        : profiles.getTopFavoriteBooks(profile);

    var focusMinutes = profile?.focusMinutes ?? 0;
    var allBooks = const <Book>[];
    var following = false;
    if (isOwn) {
      // Own profile: the exact total from the sessions, and keep the public
      // copy in step (it also counts sessions from before it existed).
      final sessions = await ref.read(sessionRepositoryProvider).listSessions();
      focusMinutes = sessions.fold<int>(0, (sum, s) => sum + s.minutes);
      if (focusMinutes != (profile?.focusMinutes ?? 0)) {
        profiles.setFocusMinutes(uid, focusMinutes).ignore();
      }
      // Older profiles stored a name taken from the email: keep only @.
      final handle = profile?.username;
      if (handle != null && profile!.displayName != handle) {
        profiles.usePublicHandle(uid, handle).ignore();
      }
      allBooks = await ref.read(bookRepositoryProvider).listBooks();
    } else {
      following = await ref.read(followRepositoryProvider).isFollowing(uid);
    }

    final c = await counts;
    return ProfileData(
      uid: uid,
      isOwn: isOwn,
      profile: profile,
      readThisYear: c.thisYear,
      totalRead: c.total,
      focusMinutes: focusMinutes,
      favorites: await favorites,
      recent: await recent,
      following: following,
      allBooks: allBooks,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return DataFutureBuilder<ProfileData>(
      key: ValueKey(username),
      load: () => _load(ref),
      refresh: profileViewRefreshProvider,
      loading: (_) => const Center(child: CircularProgressIndicator()),
      isEmpty: (d) => d.notFound,
      empty: (context) => EmptyState(
        icon: Icons.person_search_rounded,
        message: l10n.profileNotFound(username ?? ''),
        actionLabel: l10n.friendsFind,
        onAction: () => context.go('/friends'),
      ),
      builder: (context, data) => _ProfileBody(data: data),
    );
  }
}

class _ProfileBody extends ConsumerWidget {
  const _ProfileBody({required this.data});

  final ProfileData data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).value;
    final isGuest = data.isOwn && (user?.isGuest ?? true);
    final wide = windowSizeOf(context) == WindowSize.expanded;

    final header = _Header(data: data, isGuest: isGuest);
    final stats = _StatsRow(data: data);
    final Widget favorites = data.isOwn
        ? TourAnchor(
            id: 'profile.favorites',
            child: _Favorites(data: data),
          )
        : _Favorites(data: data);
    final recent = _Recent(data: data);
    final guest = isGuest
        ? Padding(
            padding: const EdgeInsets.only(top: 16),
            child: GuestAccountCard(
              message: AppLocalizations.of(context).profileGuestCard,
            ),
          )
        : const SizedBox.shrink();

    if (wide) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 2, child: Column(children: [header, stats, guest])),
            const SizedBox(width: 32),
            Expanded(flex: 3, child: Column(children: [favorites, recent])),
          ],
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [header, stats, guest, favorites, recent],
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.data, required this.isGuest});

  final ProfileData data;
  final bool isGuest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final user = ref.watch(authStateProvider).value;
    final profile = data.profile;
    // Only the @username is shown, never a name taken from the email.
    final name = isGuest
        ? l10n.accountGuest
        : profile?.handle ??
              (profile?.displayName.isNotEmpty ?? false
                  ? profile!.displayName
                  : (user?.friendlyName ?? ''));
    final photo = profile?.photoUrl ?? (data.isOwn ? user?.photoUrl : null);
    return Column(
      children: [
        NameAvatar(
          name: profile?.username ?? name,
          photoUrl: photo,
          radius: 44,
        ),
        const SizedBox(height: 12),
        Text(
          name,
          style: theme.textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        if (!data.isOwn && profile != null) ...[
          const SizedBox(height: 12),
          FollowButton(
            uid: data.uid,
            name: name,
            initiallyFollowing: data.following,
          ),
        ],
        const SizedBox(height: 16),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.data});

  final ProfileData data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = intlLocaleOf(context);
    final hours = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: data.focusMinutes % 60 == 0 ? 0 : 1,
    ).format(data.focusMinutes / 60);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Stat(
              value: '${data.readThisYear}',
              label: l10n.profileReadThisYear,
            ),
            _Stat(value: '${data.totalRead}', label: l10n.profileTotalRead),
            _Stat(
              value: l10n.hoursValue(hours),
              label: l10n.profileHoursFocused,
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Semantics(
        container: true,
        label: '$label: $value',
        excludeSemantics: true,
        child: Column(
          children: [
            Text(value, style: theme.textTheme.headlineSmall),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text, this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.titleLarge),
          ),
          ?action,
        ],
      ),
    );
  }
}

/// Four equal columns that fit the width (covers 2:3).
double _slotWidth(double maxWidth) =>
    ((maxWidth - 3 * 12) / 4).clamp(48.0, 130.0);

class _Favorites extends ConsumerWidget {
  const _Favorites({required this.data});

  final ProfileData data;

  Future<void> _fillSlot(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final book = await showFavoritePicker(
      context,
      books: data.allBooks,
      exclude: {for (final b in data.favorites) b.id},
    );
    if (book == null) return;
    await saveFavorites(ref, l10n, [...data.favorites, book]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final favs = data.favorites;
    if (!data.isOwn && favs.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionTitle(text: l10n.profileFavorites),
          Text(l10n.profileNoFavoritesOther, style: theme.textTheme.bodyMedium),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(
          text: l10n.profileFavorites,
          action: data.isOwn && favs.isNotEmpty
              ? TextButton.icon(
                  onPressed: () => showFavoritesEditor(
                    context,
                    favorites: favs,
                    allBooks: data.allBooks,
                  ),
                  icon: const Icon(Icons.edit_rounded, size: 18),
                  label: Text(l10n.profileEdit),
                )
              : null,
        ),
        LayoutBuilder(
          builder: (context, c) {
            final w = _slotWidth(c.maxWidth);
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < UserProfile.maxFavorites; i++)
                  i < favs.length
                      ? _FilledSlot(
                          book: favs[i],
                          position: i + 1,
                          width: w,
                          onTap: data.isOwn
                              ? () => context.push('/book/${favs[i].id}')
                              : null,
                        )
                      : _EmptySlot(
                          width: w,
                          onTap: data.isOwn
                              ? () => _fillSlot(context, ref)
                              : null,
                        ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _FilledSlot extends StatelessWidget {
  const _FilledSlot({
    required this.book,
    required this.position,
    required this.width,
    this.onTap,
  });

  final Book book;
  final int position;
  final double width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      container: true,
      button: onTap != null,
      label: l10n.favoriteSlotLabel(position, book.title),
      excludeSemantics: true,
      child: Tooltip(
        excludeFromSemantics: true,
        message: book.title,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.85, end: 1),
          duration: motion(context, kMedium),
          curve: Curves.easeOutBack,
          builder: (_, v, child) => Transform.scale(scale: v, child: child),
          child: InkWell(
            borderRadius: BorderRadius.circular(6),
            onTap: onTap,
            child: BookCover(
              title: book.title,
              coverUrl: book.info.coverUrl,
              author: book.authors.firstOrNull,
              spine: book.spine,
              width: width,
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptySlot extends StatelessWidget {
  const _EmptySlot({required this.width, this.onTap});

  final double width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final label = onTap != null
        ? l10n.profileAddFavorite
        : l10n.profileEmptySlot;
    return Semantics(
      container: true,
      button: onTap != null,
      label: label,
      excludeSemantics: true,
      child: Tooltip(
        excludeFromSemantics: true,
        message: label,
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: onTap,
          child: Container(
            width: width,
            height: width * 1.5,
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: scheme.outlineVariant, width: 1.5),
            ),
            child: onTap != null
                ? Icon(Icons.add_rounded, color: scheme.primary, size: 28)
                : null,
          ),
        ),
      ),
    );
  }
}

class _Recent extends StatelessWidget {
  const _Recent({required this.data});

  final ProfileData data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(text: l10n.profileRecentlyRead),
        if (data.recent.isEmpty)
          Text(l10n.profileNoRecent, style: theme.textTheme.bodyMedium)
        else
          LayoutBuilder(
            builder: (context, c) {
              final w = _slotWidth(c.maxWidth);
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final (i, b) in data.recent.indexed) ...[
                    if (i > 0) const SizedBox(width: 12),
                    SizedBox(
                      width: w,
                      child: Column(
                        children: [
                          Semantics(
                            container: true,
                            button: data.isOwn,
                            label: b.title,
                            excludeSemantics: true,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(6),
                              onTap: data.isOwn
                                  ? () => context.push('/book/${b.id}')
                                  : null,
                              child: BookCover(
                                title: b.title,
                                coverUrl: b.info.coverUrl,
                                author: b.authors.firstOrNull,
                                spine: b.spine,
                                width: w,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (b.rating != null)
                            FittedBox(
                              child: StarsDisplay(rating: b.rating!, size: 14),
                            ),
                        ],
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
      ],
    );
  }
}
