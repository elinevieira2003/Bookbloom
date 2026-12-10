import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/theme/palette.dart';
import 'focus_session.dart';

/// Draws a plant at a growth value from 0 (seed) to 4 (fully grown).
/// Values in between blend smoothly, so growth can be animated
/// (spec §8.4: seed → sprout → small → medium → full).
/// No withered plants: every stage looks healthy and cheerful.
class PlantPainter extends CustomPainter {
  PlantPainter({
    required this.type,
    required this.growth,
    this.sway = 0,
    this.showGround = true,
  });

  final PlantType type;

  /// 0–4, may be fractional.
  final double growth;

  /// −1…1 gentle side-to-side movement while the timer runs.
  final double sway;
  final bool showGround;

  static const _ink = BrandColors.espresso;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final groundY = h * 0.86;
    final base = Offset(w / 2, groundY);
    final g = growth.clamp(0.0, 4.0);

    if (showGround) {
      final mound = Path()
        ..moveTo(w * 0.12, groundY + 2)
        ..quadraticBezierTo(w / 2, groundY - h * 0.07, w * 0.88, groundY + 2)
        ..close();
      canvas.drawPath(mound, Paint()..color = BrandColors.rust);
      canvas.drawRect(
        Rect.fromLTWH(w * 0.12, groundY, w * 0.76, h * 0.03),
        Paint()..color = BrandColors.rust,
      );
    }

    // Seed (always under the soil line, visible at the start).
    if (g < 1) {
      final seedA = (1 - g).clamp(0.0, 1.0);
      canvas.drawOval(
        Rect.fromCenter(
          center: base.translate(0, -h * 0.02),
          width: w * 0.08,
          height: w * 0.055,
        ),
        Paint()..color = BrandColors.mocha.withValues(alpha: 0.5 + 0.5 * seedA),
      );
    }
    if (g <= 0.05) return;

    canvas.save();
    // Sway: rotate around the base, more as the plant grows.
    canvas.translate(base.dx, base.dy);
    canvas.rotate(sway * 0.04 * (0.3 + g / 4));
    canvas.translate(-base.dx, -base.dy);

    switch (type) {
      case PlantType.flower:
        _flower(canvas, size, base, g);
      case PlantType.bush:
        _bush(canvas, size, base, g);
      case PlantType.tree:
        _tree(canvas, size, base, g);
    }
    canvas.restore();
  }

  Paint get _stroke => Paint()
    ..color = _ink.withValues(alpha: 0.7)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.4
    ..strokeJoin = StrokeJoin.round;

  void _leaf(Canvas canvas, Offset at, double angle, double len, Color color) {
    if (len <= 0.5) return;
    canvas.save();
    canvas.translate(at.dx, at.dy);
    canvas.rotate(angle);
    final p = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(len * 0.5, -len * 0.42, len, 0)
      ..quadraticBezierTo(len * 0.5, len * 0.42, 0, 0)
      ..close();
    canvas.drawPath(p, Paint()..color = color);
    canvas.drawPath(p, _stroke..strokeWidth = 1);
    canvas.drawLine(
      Offset.zero,
      Offset(len * 0.75, 0),
      Paint()
        ..color = BrandColors.sage.withValues(alpha: 0.8)
        ..strokeWidth = 0.8,
    );
    canvas.restore();
  }

  void _stem(Canvas canvas, Offset from, Offset to, double width, Color c) {
    final mid = Offset((from.dx + to.dx) / 2 + width, (from.dy + to.dy) / 2);
    final path = Path()
      ..moveTo(from.dx, from.dy)
      ..quadraticBezierTo(mid.dx, mid.dy, to.dx, to.dy);
    canvas.drawPath(
      path,
      Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round,
    );
  }

  void _flower(Canvas canvas, Size size, Offset base, double g) {
    final h = size.height;
    final w = size.width;
    final height = h * (0.08 + 0.17 * math.min(g, 4));
    final top = base.translate(0, -height);
    _stem(canvas, base, top, w * 0.025, BrandColors.olive);
    // Leaves appear one by one.
    final leafLen = w * 0.06 + w * 0.05 * math.min(g, 3) / 3;
    _leaf(
      canvas,
      base.translate(0, -height * 0.3),
      -2.4,
      leafLen * (g.clamp(0.4, 1.0)),
      BrandColors.olive,
    );
    if (g > 1.2) {
      _leaf(
        canvas,
        base.translate(0, -height * 0.5),
        -0.7,
        leafLen * ((g - 1.2).clamp(0.0, 1.0)),
        BrandColors.olive,
      );
    }
    if (g > 2.2) {
      _leaf(
        canvas,
        base.translate(0, -height * 0.7),
        -2.5,
        leafLen * 0.8 * ((g - 2.2).clamp(0.0, 1.0)),
        BrandColors.sage,
      );
    }
    // Bud (stage 3) opening into a bloom (stage 4).
    if (g > 2.6) {
      final open = ((g - 3).clamp(0.0, 1.0));
      final r = w * (0.035 + 0.07 * open);
      final petals = 6;
      for (var i = 0; i < petals; i++) {
        final a = i * 2 * math.pi / petals - math.pi / 2;
        final c = top + Offset(math.cos(a), math.sin(a)) * r * 0.9;
        canvas.drawCircle(
          c,
          r * (0.55 + 0.25 * open),
          Paint()
            ..color = Color.lerp(
              BrandColors.olive,
              BrandColors.dustyRose,
              0.3 + 0.7 * open,
            )!,
        );
        canvas.drawCircle(
          c,
          r * (0.55 + 0.25 * open),
          _stroke..strokeWidth = 0.9,
        );
      }
      canvas.drawCircle(top, r * 0.55, Paint()..color = BrandColors.mustard);
      canvas.drawCircle(top, r * 0.55, _stroke..strokeWidth = 0.9);
    }
  }

  void _bush(Canvas canvas, Size size, Offset base, double g) {
    final w = size.width;
    final h = size.height;
    if (g < 1.2) {
      // Sprout: two little leaves.
      final top = base.translate(0, -h * 0.1 * g);
      _stem(canvas, base, top, w * 0.02, BrandColors.olive);
      _leaf(canvas, top, -2.3, w * 0.08 * g, BrandColors.olive);
      _leaf(canvas, top, -0.8, w * 0.08 * g, BrandColors.olive);
      return;
    }
    final t = ((g - 1) / 3).clamp(0.0, 1.0);
    final radius = w * (0.09 + 0.17 * t);
    final blobs = <Offset>[
      Offset(-radius * 0.9, -radius * 0.7),
      Offset(radius * 0.9, -radius * 0.7),
      Offset(0, -radius * 1.4),
      if (g > 2.5) Offset(-radius * 0.5, -radius * 1.9),
      if (g > 2.5) Offset(radius * 0.55, -radius * 1.85),
    ];
    for (final (i, o) in blobs.indexed) {
      final c = base + o;
      final color = i.isEven
          ? BrandColors.olive
          : Color.lerp(BrandColors.olive, BrandColors.sage, 0.45)!;
      canvas.drawCircle(c, radius * 0.85, Paint()..color = color);
      canvas.drawCircle(c, radius * 0.85, _stroke);
    }
    // Berries when fully grown.
    if (g > 3.5) {
      final a = ((g - 3.5) * 2).clamp(0.0, 1.0);
      final rnd = math.Random(3);
      for (var i = 0; i < 7; i++) {
        final o =
            blobs[i % blobs.length] +
            Offset(
              (rnd.nextDouble() - 0.5) * radius,
              (rnd.nextDouble() - 0.5) * radius,
            );
        canvas.drawCircle(
          base + o,
          w * 0.018 * a,
          Paint()..color = BrandColors.terracotta,
        );
      }
    }
  }

  void _tree(Canvas canvas, Size size, Offset base, double g) {
    final w = size.width;
    final h = size.height;
    if (g < 1.2) {
      final top = base.translate(0, -h * 0.12 * g);
      _stem(canvas, base, top, w * 0.02, BrandColors.olive);
      _leaf(canvas, top, -1.2, w * 0.09 * g, BrandColors.olive);
      return;
    }
    final t = ((g - 1) / 3).clamp(0.0, 1.0);
    final trunkH = h * (0.18 + 0.32 * t);
    final trunkW = w * (0.03 + 0.05 * t);
    final top = base.translate(0, -trunkH);
    final trunk = Path()
      ..moveTo(base.dx - trunkW, base.dy)
      ..quadraticBezierTo(
        base.dx - trunkW * 0.4,
        base.dy - trunkH * 0.5,
        top.dx - trunkW * 0.4,
        top.dy,
      )
      ..lineTo(top.dx + trunkW * 0.4, top.dy)
      ..quadraticBezierTo(
        base.dx + trunkW * 0.4,
        base.dy - trunkH * 0.5,
        base.dx + trunkW,
        base.dy,
      )
      ..close();
    canvas.drawPath(trunk, Paint()..color = BrandColors.mocha);
    canvas.drawPath(trunk, _stroke);
    // Canopy.
    final r = w * (0.08 + 0.2 * t);
    final canopy = <Offset>[
      Offset(0, -r * 0.4),
      Offset(-r * 0.8, r * 0.15),
      Offset(r * 0.8, r * 0.15),
      if (g > 2.4) Offset(-r * 0.45, -r * 0.95),
      if (g > 2.4) Offset(r * 0.5, -r * 0.9),
    ];
    for (final (i, o) in canopy.indexed) {
      final c = top + o;
      final color = i.isEven
          ? BrandColors.olive
          : Color.lerp(BrandColors.olive, BrandColors.sage, 0.4)!;
      canvas.drawCircle(c, r * 0.75, Paint()..color = color);
      canvas.drawCircle(c, r * 0.75, _stroke);
    }
    // Little golden fruits when fully grown.
    if (g > 3.5) {
      final a = ((g - 3.5) * 2).clamp(0.0, 1.0);
      for (final o in [
        Offset(-r * 0.5, -r * 0.1),
        Offset(r * 0.45, -r * 0.35),
        Offset(r * 0.1, r * 0.35),
        Offset(-r * 0.15, -r * 0.8),
      ]) {
        canvas.drawCircle(
          top + o,
          w * 0.022 * a,
          Paint()..color = BrandColors.mustard,
        );
      }
    }
  }

  @override
  bool shouldRepaint(PlantPainter old) =>
      old.type != type ||
      old.growth != growth ||
      old.sway != sway ||
      old.showGround != showGround;
}

/// A plant drawing with an accessible label.
class PlantView extends StatelessWidget {
  const PlantView({
    super.key,
    required this.type,
    required this.growth,
    required this.semanticLabel,
    this.size = 120,
    this.sway = 0,
    this.showGround = true,
  });

  final PlantType type;
  final double growth;
  final String semanticLabel;
  final double size;
  final double sway;
  final bool showGround;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      image: true,
      excludeSemantics: true,
      child: CustomPaint(
        size: Size.square(size),
        painter: PlantPainter(
          type: type,
          growth: growth,
          sway: sway,
          showGround: showGround,
        ),
      ),
    );
  }
}
