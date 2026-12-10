import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/palette.dart';
import '../../l10n/generated/app_localizations.dart';
import 'illustrations.dart';

/// One Help topic: its route name, title, picture and questions.
class _Section {
  const _Section(this.id, this.title, this.art, this.qa);
  final String id;
  final String title;
  final Widget art;
  final List<(String, String)> qa;
}

List<_Section> _sections(AppLocalizations l) => [
  _Section('shelves', l.navShelves, const ShelfScene(height: 44), [
    (l.helpShelvesQ1, l.helpShelvesA1),
    (l.helpShelvesQ2, l.helpShelvesA2),
    (l.helpShelvesQ3, l.helpShelvesA3),
  ]),
  _Section(
    'adding',
    l.helpAdding,
    const HelpBadge(icon: Icons.add_rounded, color: BrandColors.mustard),
    [
      (l.helpAddingQ1, l.helpAddingA1),
      (l.helpAddingQ2, l.helpAddingA2),
      (l.helpAddingQ3, l.helpAddingA3),
    ],
  ),
  _Section('focus', l.helpFocusGarden, const GardenScene(height: 44), [
    (l.helpFocusQ1, l.helpFocusA1),
    (l.helpFocusQ2, l.helpFocusA2),
    (l.helpFocusQ3, l.helpFocusA3),
  ]),
  _Section(
    'profile',
    l.navProfile,
    const HelpBadge(icon: Icons.favorite_rounded, color: BrandColors.dustyRose),
    [(l.helpProfileQ1, l.helpProfileA1), (l.helpProfileQ2, l.helpProfileA2)],
  ),
  _Section('friends', l.navFriends, const FriendsScene(height: 44), [
    (l.helpFriendsQ1, l.helpFriendsA1),
    (l.helpFriendsQ2, l.helpFriendsA2),
    (l.helpFriendsQ3, l.helpFriendsA3),
  ]),
  _Section(
    'settings',
    l.navSettings,
    const HelpBadge(icon: Icons.tune_rounded, color: BrandColors.olive),
    [
      (l.helpSettingsQ1, l.helpSettingsA1),
      (l.helpSettingsQ2, l.helpSettingsA2),
    ],
  ),
  _Section(
    'account',
    l.accountTooltip,
    const HelpBadge(icon: Icons.person_rounded, color: BrandColors.inkBlue),
    [(l.helpAccountQ1, l.helpAccountA1), (l.helpAccountQ2, l.helpAccountA2)],
  ),
];

/// Short FAQ, one expandable topic per area (spec §8.9). The "?" button of
/// each screen opens it at that screen's topic: opened and scrolled to.
class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key, this.section});

  final String? section;

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  final _sectionKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _sectionKey.currentContext;
      if (ctx != null && ctx.mounted) {
        Scrollable.ensureVisible(ctx, duration: Duration.zero);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sections = _sections(l10n);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.helpTitle)),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(l10n.helpIntro, style: theme.textTheme.bodyLarge),
                ),
                for (final s in sections)
                  Padding(
                    key: s.id == widget.section ? _sectionKey : null,
                    padding: const EdgeInsets.only(top: 12),
                    child: _SectionCard(
                      section: s,
                      initiallyExpanded: s.id == widget.section,
                    ),
                  ),
                const SizedBox(height: 24),
                Card(
                  color: theme.colorScheme.surfaceContainerLow,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Wrap(
                      spacing: 16,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.helpStillStuck,
                          style: theme.textTheme.titleMedium,
                        ),
                        FilledButton.tonalIcon(
                          onPressed: () => context.push('/onboarding?replay=1'),
                          icon: const Icon(Icons.replay_rounded),
                          label: Text(l10n.settingsReplayTutorial),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.section, required this.initiallyExpanded});

  final _Section section;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        shape: const Border(),
        collapsedShape: const Border(),
        leading: SizedBox(
          width: 56,
          height: 44,
          child: FittedBox(child: section.art),
        ),
        title: Text(section.title, style: theme.textTheme.titleMedium),
        childrenPadding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (q, a) in section.qa) ...[
            const SizedBox(height: 8),
            Text(
              q,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(a, style: theme.textTheme.bodyMedium?.copyWith(height: 1.45)),
            const SizedBox(height: 4),
          ],
        ],
      ),
    );
  }
}
