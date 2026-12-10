import 'package:flutter/foundation.dart';

import '../../core/utils/hashing.dart';

/// Hand-drawn decorations a spine can carry (spec §8.2).
enum SpineMotif { fern, poppy, stars, leafVine, dots, stripes }

/// How a book's spine looks. Generated once from the title when the book is
/// added, then stored with the book so it never changes (spec §6).
@immutable
class SpineStyle {
  const SpineStyle({
    required this.colorIndex,
    required this.motif,
    required this.heightFactor,
  });

  /// Index into `BrandColors.spinePalette`.
  final int colorIndex;
  final SpineMotif motif;

  /// Fraction of the shelf height, 0.82–1.0.
  final double heightFactor;

  static const paletteSize = 10;
  static const minHeight = 0.82;
  static const maxHeight = 1.0;

  /// Deterministic style for [title] (same title → same spine, everywhere).
  factory SpineStyle.fromTitle(String title) {
    final h = stableHash(title.trim().toLowerCase());
    final colorIndex = h % paletteSize;
    final motif = SpineMotif.values[(h >> 8) % SpineMotif.values.length];
    // 19 steps between 0.82 and 1.0 (0.01 each).
    final step = (h >> 16) % 19;
    final heightFactor = double.parse(
      (minHeight + step * 0.01).toStringAsFixed(2),
    );
    return SpineStyle(
      colorIndex: colorIndex,
      motif: motif,
      heightFactor: heightFactor,
    );
  }

  /// Spine width in logical pixels, from the page count (spec §8.2).
  static double widthFor(int? pageCount) {
    if (pageCount == null || pageCount <= 0) return 36;
    // ~100 pages → 28 px, ~800+ pages → 56 px.
    return (28 + (pageCount - 100) * 28 / 700).clamp(28, 56).toDouble();
  }

  /// Stored names match the spec: fern, poppy, stars, leaf_vine, dots, stripes.
  static String motifName(SpineMotif m) =>
      m == SpineMotif.leafVine ? 'leaf_vine' : m.name;

  static SpineMotif motifFromName(Object? name) => switch (name) {
    'leaf_vine' => SpineMotif.leafVine,
    _ =>
      SpineMotif.values.where((m) => m.name == name).firstOrNull ??
          SpineMotif.dots,
  };

  Map<String, Object> toMap() => {
    'colorIndex': colorIndex,
    'motif': motifName(motif),
    'heightFactor': heightFactor,
  };

  factory SpineStyle.fromMap(Map<String, dynamic>? map, String title) {
    if (map == null) return SpineStyle.fromTitle(title);
    final fallback = SpineStyle.fromTitle(title);
    final color = map['colorIndex'];
    final height = map['heightFactor'];
    return SpineStyle(
      colorIndex: color is int ? color % paletteSize : fallback.colorIndex,
      motif: map.containsKey('motif')
          ? motifFromName(map['motif'])
          : fallback.motif,
      heightFactor: height is num
          ? height.toDouble().clamp(minHeight, maxHeight)
          : fallback.heightFactor,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is SpineStyle &&
      other.colorIndex == colorIndex &&
      other.motif == motif &&
      other.heightFactor == heightFactor;

  @override
  int get hashCode => Object.hash(colorIndex, motif, heightFactor);
}
