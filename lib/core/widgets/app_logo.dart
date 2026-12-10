import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/palette.dart';

/// App logo: a small stack of books with a sprout growing from the top
/// (spec §9.4). Drawn in code so it stays crisp at any size.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: const CustomPaint(painter: _LogoPainter()),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100;
    canvas.save();
    canvas.scale(s);

    final ink = Paint()
      ..color = BrandColors.espresso
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Soft round backdrop.
    canvas.drawCircle(
      const Offset(50, 54),
      44,
      Paint()..color = BrandColors.parchment.withValues(alpha: 0.55),
    );

    // Three books, slightly offset like a real stack.
    void book(Rect r, Color color, double tilt, {bool bands = true}) {
      canvas.save();
      canvas.translate(r.center.dx, r.center.dy);
      canvas.rotate(tilt);
      final rect = Rect.fromCenter(
        center: Offset.zero,
        width: r.width,
        height: r.height,
      );
      final rr = RRect.fromRectAndRadius(rect, const Radius.circular(2.5));
      canvas.drawRRect(rr, Paint()..color = color);
      // Pages on the right edge.
      final pages = Rect.fromLTWH(
        rect.right - 6,
        rect.top + 2,
        4,
        rect.height - 4,
      );
      canvas.drawRect(pages, Paint()..color = BrandColors.paper);
      if (bands) {
        final band = Paint()
          ..color = BrandColors.paper.withValues(alpha: 0.75)
          ..strokeWidth = 1.4;
        canvas.drawLine(
          Offset(rect.left + 6, rect.top + 2),
          Offset(rect.left + 6, rect.bottom - 2),
          band,
        );
        canvas.drawLine(
          Offset(rect.left + 10, rect.top + 2),
          Offset(rect.left + 10, rect.bottom - 2),
          band,
        );
      }
      canvas.drawRRect(rr, ink);
      canvas.restore();
    }

    book(const Rect.fromLTWH(20, 72, 62, 14), BrandColors.olive, 0);
    book(const Rect.fromLTWH(24, 58, 54, 14), BrandColors.terracotta, -0.04);
    book(const Rect.fromLTWH(28, 45, 46, 13), BrandColors.mustard, 0.03);

    // Sprout: stem + two leaves.
    final stem = Path()
      ..moveTo(51, 45)
      ..cubicTo(50, 36, 53, 30, 51, 22);
    canvas.drawPath(
      stem,
      Paint()
        ..color = BrandColors.olive
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
    void leaf(Offset base, double angle, double len) {
      canvas.save();
      canvas.translate(base.dx, base.dy);
      canvas.rotate(angle);
      final p = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(len * 0.5, -len * 0.42, len, 0)
        ..quadraticBezierTo(len * 0.5, len * 0.42, 0, 0)
        ..close();
      canvas.drawPath(p, Paint()..color = BrandColors.olive);
      canvas.drawPath(p, ink..strokeWidth = 1.6);
      canvas.drawLine(
        Offset.zero,
        Offset(len * 0.8, 0),
        Paint()
          ..color = BrandColors.sage
          ..strokeWidth = 1,
      );
      canvas.restore();
    }

    leaf(const Offset(51, 30), -math.pi * 0.22, 17);
    leaf(const Offset(51, 26), -math.pi * 0.8, 15);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
