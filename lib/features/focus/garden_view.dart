import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/fallback_localizations.dart';
import '../../core/data/data_providers.dart';
import '../../core/theme/palette.dart';
import '../../core/utils/motion.dart';
import '../../core/widgets/data_future_builder.dart';
import '../../core/widgets/state_views.dart';
import '../../l10n/generated/app_localizations.dart';
import 'focus_session.dart';
import 'focus_session_notifier.dart';
import 'plant_labels.dart';
import 'plant_painter.dart';

/// My garden (spec §8.4): every plant grown while reading, newest first.
/// Fully grown plants are highlighted; partial ones are little sprouts.
/// Nothing ever withers.
class GardenView extends ConsumerWidget {
  const GardenView({super.key, required this.onStartSession, this.newPlantId});

  final VoidCallback onStartSession;

  /// The plant just added, which pops in once.
  final String? newPlantId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return DataFutureBuilder<List<FocusSession>>(
      load: () => ref.read(sessionRepositoryProvider).listSessions(),
      refresh: sessionsRefreshProvider,
      loading: (_) => const LoadingSkeleton(shelves: 1),
      isEmpty: (s) => s.isEmpty,
      empty: (_) => EmptyState(
        illustration: PlantView(
          type: PlantType.flower,
          growth: 0.6,
          size: 110,
          semanticLabel: l10n.plantSemantic(l10n.plantFlower, 0),
        ),
        message: l10n.gardenEmpty,
        actionLabel: l10n.startFocus,
        onAction: onStartSession,
      ),
      builder: (context, sessions) => _Garden(
        sessions: sessions,
        now: ref.read(clockProvider)(),
        newPlantId: newPlantId,
      ),
    );
  }
}

class _Garden extends StatelessWidget {
  const _Garden({required this.sessions, required this.now, this.newPlantId});

  final List<FocusSession> sessions;
  final DateTime now;
  final String? newPlantId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final weekStart = DateTime(
      now.year,
      now.month,
      now.day - (now.weekday - 1),
    );
    final weekMinutes = sessions
        .where((s) => !s.endedAt.isBefore(weekStart))
        .fold<int>(0, (sum, s) => sum + s.minutes);
    final grown = sessions.where((s) => s.completed).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Row(
          children: [
            Expanded(
              child: _Stat(
                icon: Icons.schedule_rounded,
                label: l10n.gardenThisWeek,
                value: l10n.minutesCount(weekMinutes),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _Stat(
                icon: Icons.local_florist_rounded,
                label: l10n.gardenGrown,
                value: l10n.gardenPlantsCount(grown),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        CustomPaint(
          painter: _GroundPainter(
            dark: Theme.of(context).brightness == Brightness.dark,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 16, 12, 20),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 4,
              runSpacing: 4,
              children: [
                for (final s in sessions)
                  _PlantTile(
                    key: ValueKey(s.id),
                    session: s,
                    isNew: s.id == newPlantId,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(icon, color: theme.colorScheme.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.bodySmall),
                  Text(value, style: theme.textTheme.titleMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlantTile extends StatelessWidget {
  const _PlantTile({super.key, required this.session, required this.isNew});

  final FocusSession session;
  final bool isNew;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final date = DateFormat.yMMMd(intlLocaleOf(context))
        .format(session.endedAt);
    final name = plantName(l10n, session.plantType);
    final label = l10n.gardenPlantLabel(name, date, session.bookTitle);
    final full = session.completed;

    Widget tile = Tooltip(
      message: label,
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () => _showDetails(context),
          child: SizedBox.square(
            dimension: 96,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (full)
                  Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: BrandColors.mustard.withValues(alpha: 0.28),
                    ),
                  ),
                PlantView(
                  type: session.plantType,
                  growth: session.plantStage.toDouble(),
                  size: 88,
                  semanticLabel: label,
                ),
                if (full)
                  const PositionedDirectional(
                    top: 4,
                    end: 6,
                    child: Icon(
                      Icons.star_rounded,
                      size: 18,
                      color: BrandColors.mustard,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    if (isNew) {
      tile = TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.3, end: 1),
        duration: motion(context, kLong),
        curve: Curves.easeOutBack,
        builder: (_, v, child) => Transform.scale(scale: v, child: child),
        child: tile,
      );
    }
    return tile;
  }

  void _showDetails(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final date = DateFormat.yMMMMd(intlLocaleOf(context))
        .add_jm()
        .format(session.endedAt);
    final name = plantName(l10n, session.plantType);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PlantView(
                type: session.plantType,
                growth: session.plantStage.toDouble(),
                size: 140,
                semanticLabel: l10n.plantSemantic(
                  name,
                  session.plantStage * 25,
                ),
              ),
              Text(name, style: theme.textTheme.titleLarge),
              Text(
                session.completed ? l10n.plantComplete : l10n.plantPartial,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.menu_book_rounded),
                title: Text(session.bookTitle),
                subtitle: Text(l10n.pagesReadCount(session.pagesRead)),
              ),
              ListTile(
                leading: const Icon(Icons.schedule_rounded),
                title: Text(l10n.minutesCount(session.minutes)),
                subtitle: Text(date),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Soft rolling hills behind the garden, in the brand greens.
class _GroundPainter extends CustomPainter {
  _GroundPainter({required this.dark});

  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final r = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(20),
    );
    canvas.save();
    canvas.clipRRect(r);
    canvas.drawRRect(
      r,
      Paint()
        ..color = (dark ? BrandColors.olive : BrandColors.sage).withValues(
          alpha: dark ? 0.25 : 0.22,
        ),
    );
    final hill = Path()..moveTo(0, size.height * 0.35);
    hill.cubicTo(
      size.width * 0.3,
      size.height * 0.2,
      size.width * 0.6,
      size.height * 0.5,
      size.width,
      size.height * 0.3,
    );
    hill
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      hill,
      Paint()..color = BrandColors.olive.withValues(alpha: dark ? 0.2 : 0.14),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_GroundPainter old) => old.dark != dark;
}
