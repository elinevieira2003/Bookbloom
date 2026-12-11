import 'package:material_ui/material_ui.dart';

import '../../features/focus/focus_running_pill.dart';
import '../../features/help/tour/tour_anchor.dart';
import '../utils/breakpoints.dart';
import 'account_button.dart';
import 'help_button.dart';

/// Standard page for every main screen: title, Help (?) and Account
/// buttons always top-right (spec §10.9), centered content on wide screens.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.title,
    required this.helpSection,
    required this.body,
    this.floatingActionButton,
    this.showFocusPill = true,
  });

  final String title;
  final String helpSection;
  final Widget body;
  final Widget? floatingActionButton;

  /// The "Focus running" pill; off on the Focus screen itself.
  final bool showFocusPill;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          if (showFocusPill) const FocusRunningPill(),
          TourAnchor(
            id: 'help.$helpSection',
            child: HelpButton(section: helpSection),
          ),
          TourAnchor(id: 'account.$helpSection', child: const AccountButton()),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: floatingActionButton,
      body: SafeArea(
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
            child: body,
          ),
        ),
      ),
    );
  }
}

/// Friendly "coming soon" body used by Phase 0 placeholder screens.
class PlaceholderBody extends StatelessWidget {
  const PlaceholderBody({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 72, color: theme.colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Text(
                message,
                style: theme.textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
