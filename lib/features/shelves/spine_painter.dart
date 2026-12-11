import 'package:intl/intl.dart' show Bidi;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/theme/palette.dart';
import 'spine_style.dart';

/// Ink color for a spine: cream on dark spines, espresso on light ones
/// (spec §9.2), so motifs and titles stay readable.
Color spineInk(Color background) =>
    ThemeData.estimateBrightnessForColor(background) == Brightness.dark
    ? BrandColors.paper
    : BrandColors.espresso;

Color spineColor(SpineStyle style) =>
    BrandColors.spinePalette[style.colorIndex %
        BrandColors.spinePalette.length];

/// Paints one book spine: colored body with soft paper grain, bands near the
/// top and bottom, a hand-drawn motif, the title in vertical text, the
/// author's last name, plus a bookmark ribbon (Reading) and a heart
/// (favorite). Spec §8.2.
/// Titles can be in any script, whatever the app language, so the text
/// direction comes from the title itself (Arabic or Urdu titles are RTL).
TextDirection _directionOf(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;

class SpinePainter extends CustomPainter {
  SpinePainter({
    required this.style,
    required this.title,
    required this.author,
    this.progress,
    this.favorite = false,
    this.dim = false,
    this.fontFamily,
    // Repaint when web fonts finish loading, so titles switch to Lora.
  }) : super(repaint: PaintingBinding.instance.systemFonts);

  final SpineStyle style;
  final String title;
  final String? author;

  /// 0–1 for books being read (ribbon length); null hides the ribbon.
  final double? progress;
  final bool favorite;

  /// Slightly darker look for dark mode (illustrations keep the palette).
  final bool dim;

  /// Serif heading font from the theme (Lora); falls back to any serif.
  final String? fontFamily;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    var bg = spineColor(style);
    if (dim) bg = Color.lerp(bg, Colors.black, 0.12)!;
    final ink = spineInk(bg);
    final rect = Offset.zero & size;
    final body = RRect.fromRectAndCorners(
      rect,
      topLeft: const Radius.circular(3),
      topRight: const Radius.circular(3),
      bottomLeft: const Radius.circular(2),
      bottomRight: const Radius.circular(2),
    );

    // Body + a gentle shade on the right edge for roundness.
    canvas.drawRRect(body, Paint()..color = bg);
    canvas.save();
    canvas.clipRRect(body);
    canvas.drawRect(
      Rect.fromLTWH(w * 0.78, 0, w * 0.22, h),
      Paint()..color = Colors.black.withValues(alpha: 0.10),
    );
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w * 0.12, h),
      Paint()..color = Colors.white.withValues(alpha: 0.08),
    );

    // Paper grain: tiny deterministic specks.
    final rnd = math.Random(style.colorIndex * 31 + title.length);
    final speck = Paint()..color = ink.withValues(alpha: 0.07);
    for (var i = 0; i < (w * h / 40).round(); i++) {
      canvas.drawCircle(
        Offset(rnd.nextDouble() * w, rnd.nextDouble() * h),
        rnd.nextDouble() * 0.7 + 0.2,
        speck,
      );
    }

    // Bands near top and bottom.
    final band = Paint()
      ..color = ink.withValues(alpha: 0.75)
      ..strokeWidth = 1.2;
    for (final y in [h * 0.07, h * 0.095, h * 0.905, h * 0.93]) {
      canvas.drawLine(Offset(3, y), Offset(w - 3, y), band);
    }

    // Motif: in the upper area, between the band and the title.
    final motifRect = Rect.fromLTWH(3, h * 0.12, w - 6, h * 0.16);
    _paintMotif(canvas, motifRect, ink.withValues(alpha: 0.85));

    // Title (vertical, reads bottom-to-top like most spines).
    final titleTop = h * 0.31;
    final titleBottom = h * 0.80;
    _paintVerticalText(
      canvas,
      text: title,
      center: Offset(w / 2, (titleTop + titleBottom) / 2),
      maxLength: titleBottom - titleTop,
      maxThickness: w - 8,
      color: ink,
      fontSize: (w * 0.36).clamp(10.0, 15.0),
      weight: FontWeight.w600,
    );

    // Author's last name, small, at the bottom.
    final last = _lastName(author);
    if (last != null) {
      final tp = TextPainter(
        text: TextSpan(
          text: last,
          style: TextStyle(
            color: ink.withValues(alpha: 0.9),
            fontSize: (w * 0.22).clamp(7.0, 9.5),
            fontFamily: fontFamily ?? 'serif',
          ),
        ),
        textDirection: _directionOf(last),
        maxLines: 1,
        ellipsis: '…',
      )..layout(maxWidth: w - 4);
      tp.paint(canvas, Offset((w - tp.width) / 2, h * 0.835));
    }

    // Favorite heart, just under the top bands.
    if (favorite) {
      _paintHeart(
        canvas,
        Offset(w / 2, h * 0.29),
        (w * 0.14).clamp(3.5, 6),
        BrandColors.dustyRose == bg
            ? BrandColors.rust
            : const Color(0xFFE7837A),
      );
    }
    canvas.restore();

    // Bookmark ribbon hanging from the top (outside the clip on purpose).
    final p = progress;
    if (p != null) {
      final ribbonW = (w * 0.22).clamp(5.0, 9.0);
      final len = 8 + (h * 0.32) * p.clamp(0, 1);
      final x = w * 0.68;
      final path = Path()
        ..moveTo(x, -2)
        ..lineTo(x + ribbonW, -2)
        ..lineTo(x + ribbonW, len)
        ..lineTo(x + ribbonW / 2, len - ribbonW * 0.6)
        ..lineTo(x, len)
        ..close();
      canvas.drawPath(path, Paint()..color = BrandColors.terracotta);
      canvas.drawPath(
        path,
        Paint()
          ..color = BrandColors.espresso.withValues(alpha: 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8,
      );
    }

    // Outline.
    canvas.drawRRect(
      body,
      Paint()
        ..color = BrandColors.espresso.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  static String? _lastName(String? author) {
    final a = author?.trim();
    if (a == null || a.isEmpty) return null;
    return a.split(RegExp(r'\s+')).last;
  }

  void _paintVerticalText(
    Canvas canvas, {
    required String text,
    required Offset center,
    required double maxLength,
    required double maxThickness,
    required Color color,
    required double fontSize,
    FontWeight? weight,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: weight,
          fontFamily: fontFamily ?? 'serif',
          height: 1.1,
        ),
      ),
      textDirection: _directionOf(text),
      maxLines: maxThickness > fontSize * 2.6 ? 2 : 1,
      ellipsis: '…',
      textAlign: TextAlign.center,
    )..layout(maxWidth: maxLength);
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-math.pi / 2);
    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
    canvas.restore();
  }

  void _paintHeart(Canvas canvas, Offset c, double r, Color color) {
    final path = Path()
      ..moveTo(c.dx, c.dy + r * 0.9)
      ..cubicTo(
        c.dx - r * 1.6,
        c.dy - r * 0.2,
        c.dx - r * 0.7,
        c.dy - r * 1.3,
        c.dx,
        c.dy - r * 0.45,
      )
      ..cubicTo(
        c.dx + r * 0.7,
        c.dy - r * 1.3,
        c.dx + r * 1.6,
        c.dy - r * 0.2,
        c.dx,
        c.dy + r * 0.9,
      )
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _paintMotif(Canvas canvas, Rect r, Color ink) {
    final stroke = Paint()
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;
    final fill = Paint()..color = ink;
    final cx = r.center.dx;
    switch (style.motif) {
      case SpineMotif.fern:
        // A central stem with little leaflets.
        canvas.drawLine(Offset(cx, r.bottom), Offset(cx, r.top), stroke);
        for (var i = 0; i < 5; i++) {
          final y = r.bottom - (i + 1) * r.height / 6;
          final len = r.width * 0.32 * (1 - i * 0.12);
          canvas.drawLine(Offset(cx, y), Offset(cx - len, y - 3), stroke);
          canvas.drawLine(Offset(cx, y), Offset(cx + len, y - 3), stroke);
        }
      case SpineMotif.poppy:
        // A round flower on a stem.
        final head = Offset(cx, r.top + r.height * 0.32);
        final pr = math.min(r.width, r.height) * 0.22;
        canvas.drawLine(head, Offset(cx, r.bottom), stroke);
        for (var i = 0; i < 4; i++) {
          final a = i * math.pi / 2 + math.pi / 4;
          canvas.drawCircle(
            head + Offset(math.cos(a), math.sin(a)) * pr * 0.7,
            pr * 0.6,
            Paint()..color = ink.withValues(alpha: 0.55),
          );
        }
        canvas.drawCircle(head, pr * 0.35, fill);
      case SpineMotif.stars:
        void star(Offset c, double s) {
          for (var i = 0; i < 4; i++) {
            final a = i * math.pi / 4;
            canvas.drawLine(
              c - Offset(math.cos(a), math.sin(a)) * s,
              c + Offset(math.cos(a), math.sin(a)) * s,
              stroke,
            );
          }
        }
        star(Offset(cx - r.width * 0.2, r.top + r.height * 0.25), 3);
        star(Offset(cx + r.width * 0.18, r.top + r.height * 0.55), 2.4);
        star(Offset(cx - r.width * 0.05, r.top + r.height * 0.88), 2);
      case SpineMotif.leafVine:
        final path = Path()..moveTo(cx, r.bottom);
        for (var i = 0; i < 3; i++) {
          final y0 = r.bottom - i * r.height / 3;
          final dir = i.isEven ? 1 : -1;
          path.quadraticBezierTo(
            cx + dir * r.width * 0.3,
            y0 - r.height / 6,
            cx,
            y0 - r.height / 3,
          );
        }
        canvas.drawPath(path, stroke);
        for (var i = 0; i < 3; i++) {
          final y = r.bottom - (i + 0.5) * r.height / 3;
          final dir = i.isEven ? -1.0 : 1.0;
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(cx + dir * r.width * 0.2, y),
              width: r.width * 0.28,
              height: 4,
            ),
            fill,
          );
        }
      case SpineMotif.dots:
        for (var row = 0; row < 4; row++) {
          for (var col = 0; col < 3; col++) {
            final x = r.left + r.width * (0.2 + col * 0.3);
            final y = r.top + r.height * (0.15 + row * 0.24);
            if ((row + col).isEven) canvas.drawCircle(Offset(x, y), 1.3, fill);
          }
        }
      case SpineMotif.stripes:
        for (var i = 0; i < 4; i++) {
          final y = r.top + r.height * (0.15 + i * 0.23);
          canvas.drawLine(
            Offset(r.left + 2, y + 2),
            Offset(r.right - 2, y - 2),
            stroke..strokeWidth = 1.6,
          );
        }
    }
  }

  @override
  bool shouldRepaint(SpinePainter old) =>
      old.style != style ||
      old.title != title ||
      old.author != author ||
      old.progress != progress ||
      old.favorite != favorite ||
      old.dim != dim ||
      old.fontFamily != fontFamily;
}

/// The wooden plank books stand on (spec §8.2), in the brand rust color.
class ShelfPlankPainter extends CustomPainter {
  const ShelfPlankPainter({this.dark = false});

  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final top = Color.lerp(BrandColors.mustard, BrandColors.rust, 0.55)!;
    final front = dark ? BrandColors.espresso : BrandColors.rust;
    final topH = size.height * 0.35;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, topH + 2),
        const Radius.circular(3),
      ),
      Paint()..color = top,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, topH, size.width, size.height - topH),
        const Radius.circular(3),
      ),
      Paint()..color = front,
    );
    // Wood grain lines.
    final grain = Paint()
      ..color = BrandColors.espresso.withValues(alpha: 0.25)
      ..strokeWidth = 1;
    final rnd = math.Random(7);
    for (var i = 0; i < size.width / 60; i++) {
      final x = rnd.nextDouble() * size.width;
      final y = topH + 3 + rnd.nextDouble() * (size.height - topH - 6);
      canvas.drawLine(
        Offset(x, y),
        Offset(x + 20 + rnd.nextDouble() * 30, y),
        grain,
      );
    }
    // Soft shadow under the plank.
    canvas.drawRect(
      Rect.fromLTWH(4, size.height, size.width - 8, 3),
      Paint()..color = Colors.black.withValues(alpha: 0.12),
    );
  }

  @override
  bool shouldRepaint(ShelfPlankPainter old) => old.dark != dark;
}
