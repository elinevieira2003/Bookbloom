import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/palette.dart';
import '../../core/utils/chime.dart';
import '../../core/utils/motion.dart';
import '../../l10n/generated/app_localizations.dart';
import '../settings/settings_notifier.dart';
import 'focus_session_notifier.dart';
import 'plant_labels.dart';
import 'plant_painter.dart';

/// The running timer: big clock, the plant growing inside a progress ring,
/// Pause/Resume and Finish (spec §8.4).
class FocusRunningView extends ConsumerStatefulWidget {
  const FocusRunningView({
    super.key,
    required this.run,
    required this.onFinish,
  });

  final RunningFocus run;
  final VoidCallback onFinish;

  @override
  ConsumerState<FocusRunningView> createState() => _FocusRunningViewState();
}

class _FocusRunningViewState extends ConsumerState<FocusRunningView>
    with TickerProviderStateMixin {
  Timer? _ticker;
  late final AnimationController _sway = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  );
  late final AnimationController _confetti = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  late int _lastStage = widget.run.stage(ref.read(clockProvider)());

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateSway();
  }

  @override
  void didUpdateWidget(FocusRunningView old) {
    super.didUpdateWidget(old);
    _updateSway();
  }

  bool get _reduceMotion => MediaQuery.disableAnimationsOf(context);

  void _updateSway() {
    if (widget.run.isPaused || _reduceMotion) {
      _sway.stop();
    } else if (!_sway.isAnimating) {
      _sway.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _sway.dispose();
    _confetti.dispose();
    super.dispose();
  }

  void _checkGrown(int stage) {
    if (stage == 4 && _lastStage < 4) {
      if (!_reduceMotion) _confetti.forward(from: 0);
      if (ref.read(settingsProvider).finishAlert) {
        playFinishChime();
      } else {
        HapticFeedback.mediumImpact();
      }
    }
    _lastStage = stage;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final notifier = ref.read(focusSessionProvider.notifier);
    final run = widget.run;
    final now = ref.watch(clockProvider)();
    final elapsed = run.elapsed(now);
    final stage = run.stage(now);
    final growth = run.growth(now);
    _checkGrown(stage);
    final left = run.plant.growTime - elapsed;
    final name = plantName(l10n, run.plant);
    final time = formatTimer(elapsed);

    return LayoutBuilder(
      builder: (context, c) {
        final ring = math.min(280.0, c.maxWidth - 48).clamp(160.0, 280.0);
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          child: Column(
            children: [
              Text(
                run.bookTitle,
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),
              SizedBox.square(
                dimension: ring,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(end: growth),
                      duration: motion(context, kLong),
                      builder: (_, v, _) => CircularProgressIndicator(
                        value: v,
                        strokeWidth: 10,
                        strokeCap: StrokeCap.round,
                        backgroundColor:
                            theme.colorScheme.surfaceContainerHighest,
                        color: BrandColors.olive,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(ring * 0.1),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(end: stage.toDouble()),
                        duration: motion(context, kLong),
                        curve: Curves.easeOutBack,
                        builder: (_, g, _) => AnimatedBuilder(
                          animation: _sway,
                          builder: (_, _) => PlantView(
                            type: run.plant,
                            growth: g,
                            size: ring * 0.8,
                            sway:
                                Curves.easeInOut.transform(_sway.value) * 2 - 1,
                            semanticLabel: l10n.plantSemantic(
                              name,
                              (growth * 100).round(),
                            ),
                          ),
                        ),
                      ),
                    ),
                    IgnorePointer(
                      child: AnimatedBuilder(
                        animation: _confetti,
                        builder: (_, _) => _confetti.isAnimating
                            ? CustomPaint(
                                painter: _LeafConfettiPainter(_confetti.value),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Semantics(
                label: l10n.focusTimerSemantic(time),
                excludeSemantics: true,
                child: Text(
                  time,
                  style: theme.textTheme.displayMedium?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                run.isPaused
                    ? l10n.focusPaused
                    : stage >= 4
                    ? l10n.focusFullyGrown
                    : l10n.focusTimeLeft((left.inSeconds / 60).ceil()),
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(140, 52),
                    ),
                    onPressed: run.isPaused ? notifier.resume : notifier.pause,
                    icon: Icon(
                      run.isPaused
                          ? Icons.play_arrow_rounded
                          : Icons.pause_rounded,
                    ),
                    label: Text(
                      run.isPaused ? l10n.focusResume : l10n.focusPause,
                    ),
                  ),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(140, 52),
                    ),
                    onPressed: widget.onFinish,
                    icon: const Icon(Icons.check_rounded),
                    label: Text(l10n.focusFinish),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

/// A small burst of falling leaves when the plant is fully grown.
class _LeafConfettiPainter extends CustomPainter {
  _LeafConfettiPainter(this.t);

  final double t;

  static const _colors = [
    BrandColors.olive,
    BrandColors.sage,
    BrandColors.mustard,
    BrandColors.terracotta,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = math.Random(7);
    final fade = (1 - t).clamp(0.0, 1.0);
    for (var i = 0; i < 18; i++) {
      final angle = rnd.nextDouble() * math.pi * 2;
      final speed = 0.25 + rnd.nextDouble() * 0.3;
      final dist = size.width * speed * Curves.easeOut.transform(t);
      final x = size.width / 2 + math.cos(angle) * dist;
      final y =
          size.height * 0.45 +
          math.sin(angle) * dist +
          size.height * 0.2 * t * t;
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(angle + t * 4);
      final leaf = Path()
        ..moveTo(0, -7)
        ..quadraticBezierTo(5, 0, 0, 7)
        ..quadraticBezierTo(-5, 0, 0, -7);
      canvas.drawPath(
        leaf,
        Paint()..color = _colors[i % _colors.length].withValues(alpha: fade),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_LeafConfettiPainter old) => old.t != t;
}
