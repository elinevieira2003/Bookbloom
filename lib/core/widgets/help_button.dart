import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// "?" button, top-right on every main screen. Opens Help at [section].
class HelpButton extends StatelessWidget {
  const HelpButton({super.key, required this.section});

  final String section;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.help_outline_rounded),
      tooltip: AppLocalizations.of(context).helpTooltip,
      onPressed: () => context.push('/help/$section'),
    );
  }
}
