import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../utils/breakpoints.dart';
import '../utils/motion.dart';

/// The 5 main destinations, in tab order.
class _Destination {
  const _Destination(this.icon, this.selectedIcon, this.label);
  final IconData icon;
  final IconData selectedIcon;
  final String Function(AppLocalizations) label;
}

final _destinations = <_Destination>[
  _Destination(Icons.shelves, Icons.shelves, (l) => l.navShelves),
  _Destination(Icons.spa_outlined, Icons.spa_rounded, (l) => l.navFocus),
  _Destination(
    Icons.people_outline_rounded,
    Icons.people_rounded,
    (l) => l.navFriends,
  ),
  _Destination(
    Icons.person_outline_rounded,
    Icons.person_rounded,
    (l) => l.navProfile,
  ),
  _Destination(
    Icons.settings_outlined,
    Icons.settings_rounded,
    (l) => l.navSettings,
  ),
];

/// Responsive navigation shell (spec §13): bottom bar on phones,
/// rail on tablets, extended rail on desktop.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell>
    with SingleTickerProviderStateMixin {
  // Fade-through between tabs (spec §12): the new tab fades and rises in.
  late final _fade = AnimationController(
    vsync: this,
    duration: kMedium,
    value: 1,
  );

  StatefulNavigationShell get navigationShell => widget.navigationShell;

  @override
  void didUpdateWidget(AppShell old) {
    super.didUpdateWidget(old);
    if (old.navigationShell.currentIndex != navigationShell.currentIndex) {
      if (motion(context, kMedium) == Duration.zero) {
        _fade.value = 1;
      } else {
        _fade.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _fade.dispose();
    super.dispose();
  }

  Widget get _body {
    final curve = CurvedAnimation(parent: _fade, curve: Curves.easeOutCubic);
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0, 0.015),
          end: Offset.zero,
        ).animate(curve),
        child: navigationShell,
      ),
    );
  }

  void _go(int index) => navigationShell.goBranch(
    index,
    // Tapping the current tab again returns to its first page.
    initialLocation: index == navigationShell.currentIndex,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final size = windowSizeOf(context);

    if (size == WindowSize.compact) {
      return Scaffold(
        body: _body,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: _go,
          destinations: [
            for (final d in _destinations)
              NavigationDestination(
                icon: Icon(d.icon),
                selectedIcon: Icon(d.selectedIcon),
                label: d.label(l10n),
              ),
          ],
        ),
      );
    }

    final extended = size == WindowSize.expanded;
    return Scaffold(
      body: Row(
        children: [
          SafeArea(
            child: NavigationRail(
              extended: extended,
              labelType: extended
                  ? NavigationRailLabelType.none
                  : NavigationRailLabelType.all,
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _go,
              groupAlignment: -0.9,
              destinations: [
                for (final d in _destinations)
                  NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: Text(d.label(l10n)),
                  ),
              ],
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _body),
        ],
      ),
    );
  }
}
