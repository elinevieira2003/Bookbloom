import '../../l10n/generated/app_localizations.dart';
import 'focus_session.dart';

String plantName(AppLocalizations l10n, PlantType type) => switch (type) {
  PlantType.flower => l10n.plantFlower,
  PlantType.bush => l10n.plantBush,
  PlantType.tree => l10n.plantTree,
};

/// "12:05" or "1:02:05".
String formatTimer(Duration d) {
  String two(int n) => n.toString().padLeft(2, '0');
  final h = d.inHours;
  final m = d.inMinutes.remainder(60);
  final s = d.inSeconds.remainder(60);
  return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
}
