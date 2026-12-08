import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_scaffold.dart';
import '../../l10n/generated/app_localizations.dart';

/// Placeholder (Phase 0). Built for real in a later phase.
class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.navFriends,
      helpSection: 'friends',
      body: PlaceholderBody(
        icon: Icons.people_rounded,
        title: l10n.comingSoonTitle,
        message: l10n.friendsPlaceholder,
      ),
    );
  }
}
