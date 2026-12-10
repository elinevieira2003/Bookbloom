import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_logo.dart';
import '../../l10n/generated/app_localizations.dart';

/// Shown for a moment while we find out who is signed in.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppLogo(size: 112),
            const SizedBox(height: 24),
            Semantics(
              label: AppLocalizations.of(context).loadingLabel,
              child: const SizedBox(
                width: 120,
                child: LinearProgressIndicator(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
