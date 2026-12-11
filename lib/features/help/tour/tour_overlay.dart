import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router.dart';
import '../../../core/utils/motion.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/auth_providers.dart';
import '../onboarding.dart';
import 'tour_anchor.dart';
import 'tour_controller.dart';

/// Shows the guided tour over the whole app: the screen dims, the widget of
/// the current step stays lit, and a speech bubble explains it with Back,
/// Next and Skip. It also starts the tour after someone's first sign-in.
class TourHost extends ConsumerStatefulWidget {
  const TourHost({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<TourHost> createState() => _TourHostState();
}

class _TourHostState extends ConsumerState<TourHost> {
  Rect? _target;
  bool _ready = false;
  int _search = 0; // ignores older searches when the step changes
  Timer? _finder;
  Size? _lastSize;
  late final _router = ref.read(routerProvider);

  static const _mainTabs = [
    '/shelves',
    '/focus',
    '/friends',
    '/profile',
    '/settings',
  ];

  @override
  void initState() {
    super.initState();
    _router.routerDelegate.addListener(_maybeAutoStart);
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeAutoStart());
  }

  @override
  void dispose() {
    _router.routerDelegate.removeListener(_maybeAutoStart);
    _finder?.cancel();
    super.dispose();
  }

  String get _location => _router.routerDelegate.currentConfiguration.uri.path;

  /// First sign-in on this device (guest or account) → start the tour once
  /// the person reaches a main tab.
  void _maybeAutoStart() {
    if (!mounted || ref.read(tourProvider) != null) return;
    if (!ref.read(tourAutoStartProvider)) return;
    if (!ref.read(onboardingDoneProvider)) return;
    final uid = ref.read(authStateProvider).value?.uid;
    if (uid == null || ref.read(tourProvider.notifier).seenBy(uid)) return;
    if (!_mainTabs.contains(_location)) return;
    ref.read(tourProvider.notifier).start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final size = MediaQuery.sizeOf(context);
    if (_lastSize != null && size != _lastSize) {
      // The window was resized: measure again.
      WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    }
    _lastSize = size;
  }

  void _onStep(int? step) {
    _search++;
    _finder?.cancel();
    if (step == null) {
      setState(() {
        _ready = false;
        _target = null;
      });
      return;
    }
    final s = tourSteps[step];
    if (_location != s.route) _router.go(s.route);
    setState(() => _ready = false);
    _find(s.anchor);
  }

  /// Looks for the step's widget every 50 ms (screens may still be
  /// loading), scrolls it into view and measures it. Until it shows up the
  /// bubble waits in the middle of the screen; if it never does (e.g. no
  /// books yet), it simply stays there.
  void _find(String anchor) {
    _finder?.cancel();
    var tries = 0;
    _finder = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      tries++;
      final ctx = TourAnchor.find(anchor);
      if (ctx != null && ctx.mounted) {
        timer.cancel();
        _reveal(ctx);
      } else if (tries == 12) {
        setState(() {
          _target = null;
          _ready = true;
        });
      } else if (tries >= 60) {
        timer.cancel();
      }
    });
  }

  Future<void> _reveal(BuildContext anchor) async {
    final search = _search;
    if (Scrollable.maybeOf(anchor) != null) {
      await Scrollable.ensureVisible(
        anchor,
        alignment: 0.3,
        duration: motion(context, kMedium),
      );
    }
    if (mounted && search == _search) _measure();
  }

  void _measure() {
    final step = ref.read(tourProvider);
    if (!mounted || step == null) return;
    setState(() {
      _target = TourAnchor.rectOf(tourSteps[step].anchor);
      _ready = true;
    });
  }

  void _end() {
    ref.read(tourProvider.notifier).end(ref.read(authStateProvider).value?.uid);
  }

  void _next() {
    final step = ref.read(tourProvider);
    if (step == null) return;
    if (step == tourSteps.length - 1) {
      _end();
      _router.go('/shelves');
    } else {
      ref.read(tourProvider.notifier).next();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int?>(tourProvider, (_, step) => _onStep(step));
    ref.listen(authStateProvider.select((a) => a.value?.uid), (_, uid) {
      if (uid == null) {
        if (ref.read(tourProvider) != null) {
          ref.read(tourProvider.notifier).end(null);
        }
      } else {
        WidgetsBinding.instance.addPostFrameCallback((_) => _maybeAutoStart());
      }
    });
    final step = ref.watch(tourProvider);
    final isGuest = ref.watch(authStateProvider).value?.isGuest ?? true;

    return Stack(
      children: [
        widget.child,
        if (step != null)
          Positioned.fill(
            child: _TourLayer(
              step: step,
              target: _target,
              ready: _ready,
              guest: isGuest,
              onNext: _next,
              onBack: step > 0
                  ? () => ref.read(tourProvider.notifier).back()
                  : null,
              onSkip: () {
                _end();
                _router.go('/shelves');
              },
            ),
          ),
      ],
    );
  }
}

class _TourLayer extends StatelessWidget {
  const _TourLayer({
    required this.step,
    required this.target,
    required this.ready,
    required this.guest,
    required this.onNext,
    required this.onBack,
    required this.onSkip,
  });

  final int step;
  final Rect? target;
  final bool ready;
  final bool guest;
  final VoidCallback onNext;
  final VoidCallback? onBack;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final hole = target?.inflate(6);
    final duration = motion(context, kMedium);

    return Shortcuts(
      shortcuts: const {
        SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
      },
      child: Actions(
        actions: {
          DismissIntent: CallbackAction<DismissIntent>(
            onInvoke: (_) {
              onSkip();
              return null;
            },
          ),
        },
        child: FocusScope(
          autofocus: true,
          child: BlockSemantics(
            child: Stack(
              children: [
                // The dimmed screen with a lit hole; it swallows taps so the
                // tour can't be lost halfway.
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {},
                    child: TweenAnimationBuilder<Rect?>(
                      // With nothing to light, the hole shrinks to the
                      // middle of the screen.
                      tween: RectTween(
                        end:
                            hole ??
                            Rect.fromCenter(
                              center: MediaQuery.sizeOf(context)
                                  .center(Offset.zero),
                              width: 0,
                              height: 0,
                            ),
                      ),
                      duration: duration,
                      curve: Curves.easeOutCubic,
                      builder: (context, rect, _) => CustomPaint(
                        painter: _SpotlightPainter(
                          hole: rect == null || rect.isEmpty ? null : rect,
                          color: Colors.black.withValues(
                            alpha: dark ? 0.7 : 0.6,
                          ),
                          ring: Theme.of(context).colorScheme.primaryContainer,
                        ),
                      ),
                    ),
                  ),
                ),
                if (ready)
                  Positioned.fill(
                    child: CustomSingleChildLayout(
                      delegate: _BubbleLayout(
                        target: hole,
                        padding: MediaQuery.paddingOf(context),
                      ),
                      child: _Bubble(
                        key: ValueKey(step),
                        step: step,
                        guest: guest,
                        onNext: onNext,
                        onBack: onBack,
                        onSkip: onSkip,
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

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter({
    required this.hole,
    required this.color,
    required this.ring,
  });

  final Rect? hole;
  final Color color;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final screen = Path()..addRect(Offset.zero & size);
    final h = hole;
    if (h == null) {
      canvas.drawPath(screen, Paint()..color = color);
      return;
    }
    final rrect = RRect.fromRectAndRadius(h, const Radius.circular(16));
    canvas.drawPath(
      Path.combine(PathOperation.difference, screen, Path()..addRRect(rrect)),
      Paint()..color = color,
    );
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = ring
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) =>
      old.hole != hole || old.color != color || old.ring != ring;
}

/// Puts the bubble below the lit widget, or above it when there's more room
/// there, lined up with it and kept on screen. No widget → centered.
class _BubbleLayout extends SingleChildLayoutDelegate {
  _BubbleLayout({required this.target, required this.padding});

  final Rect? target;
  final EdgeInsets padding;

  static const _margin = 12.0;
  static const _gap = 12.0;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints c) {
    final width = math.min(360.0, c.maxWidth - 2 * _margin);
    return BoxConstraints(
      maxWidth: width,
      minWidth: width,
      maxHeight: c.maxHeight - padding.vertical - 2 * _margin,
    );
  }

  @override
  Offset getPositionForChild(Size size, Size child) {
    final t = target;
    final top = padding.top + _margin;
    final bottom = size.height - padding.bottom - _margin;
    if (t == null) {
      return Offset(
        (size.width - child.width) / 2,
        (size.height - child.height) / 2,
      );
    }
    final x = (t.center.dx - child.width / 2)
        .clamp(_margin, math.max(_margin, size.width - child.width - _margin))
        .toDouble();
    final below = bottom - t.bottom;
    final above = t.top - top;
    double y;
    if (below >= child.height + _gap) {
      y = t.bottom + _gap;
    } else if (above >= child.height + _gap) {
      y = t.top - _gap - child.height;
    } else {
      // Not enough room either way (a very tall widget): overlap its
      // bottom edge so the bubble is always fully visible.
      y = bottom - child.height;
    }
    return Offset(x, y.clamp(top, math.max(top, bottom - child.height)));
  }

  @override
  bool shouldRelayout(_BubbleLayout old) =>
      old.target != target || old.padding != padding;
}

class _Bubble extends StatelessWidget {
  const _Bubble({
    super.key,
    required this.step,
    required this.guest,
    required this.onNext,
    required this.onBack,
    required this.onSkip,
  });

  final int step;
  final bool guest;
  final VoidCallback onNext;
  final VoidCallback? onBack;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final s = tourSteps[step];
    final last = step == tourSteps.length - 1;
    final title = s.title(l10n);
    final body = s.body(l10n, guest: guest);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.9, end: 1),
      duration: motion(context, kShort),
      curve: Curves.easeOutBack,
      builder: (context, v, child) => Opacity(
        opacity: ((v - 0.9) * 10).clamp(0.0, 1.0),
        child: Transform.scale(scale: v, child: child),
      ),
      child: Semantics(
        container: true,
        liveRegion: true,
        namesRoute: true,
        scopesRoute: true,
        explicitChildNodes: true,
        label: title,
        child: Material(
          color: theme.colorScheme.surfaceContainerLowest,
          elevation: 8,
          borderRadius: BorderRadius.circular(20),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(title, style: theme.textTheme.titleLarge),
                      ),
                      Text(
                        l10n.tourProgress(step + 1, tourSteps.length),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: Text(
                    body,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                ),
                const SizedBox(height: 8),
                // Side by side when they fit; stacked (Next on top of the
                // list's end) on narrow screens or with large text.
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  spacing: 4,
                  overflowAlignment: OverflowBarAlignment.end,
                  overflowDirection: VerticalDirection.up,
                  children: [
                    TextButton(
                      onPressed: onSkip,
                      child: Text(l10n.onboardingSkip),
                    ),
                    if (onBack != null)
                      TextButton(onPressed: onBack, child: Text(l10n.tourBack)),
                    FilledButton(
                      autofocus: true,
                      onPressed: onNext,
                      child: Text(last ? l10n.tourDone : l10n.next),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
