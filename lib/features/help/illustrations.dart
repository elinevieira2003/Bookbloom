import 'package:material_ui/material_ui.dart';

import '../../core/theme/palette.dart';
import '../../core/widgets/user_avatar.dart';
import '../focus/focus_session.dart';
import '../focus/plant_painter.dart';
import '../shelves/spine_painter.dart';
import '../shelves/spine_style.dart';

/// Small scenes for onboarding and Help, built from the same painters as
/// the real app (spines, plank, plants, avatars), so they always match.
/// They are decorative: screen readers skip them.

/// A few spines standing on a wooden plank.
class ShelfScene extends StatelessWidget {
  const ShelfScene({super.key, this.height = 140});

  final double height;

  static const _books = [
    ('Fern', SpineMotif.fern, 0, 0.9),
    ('Poppy', SpineMotif.poppy, 4, 1.0),
    ('Stars', SpineMotif.stars, 8, 0.86),
    ('Vine', SpineMotif.leafVine, 6, 0.95),
    ('Dots', SpineMotif.dots, 5, 0.88),
  ];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bookH = height * 0.82;
    final spineW = height * 0.2;
    return ExcludeSemantics(
      child: SizedBox(
        height: height,
        width: spineW * _books.length + 24,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (title, motif, color, factor) in _books)
                  CustomPaint(
                    size: Size(spineW, bookH * factor),
                    painter: SpinePainter(
                      style: SpineStyle(
                        colorIndex: color,
                        motif: motif,
                        heightFactor: factor,
                      ),
                      title: '',
                      author: null,
                      progress: title == 'Poppy' ? 0.6 : null,
                      favorite: title == 'Stars',
                      dim: dark,
                    ),
                  ),
              ],
            ),
            CustomPaint(
              size: Size(spineW * _books.length + 24, height * 0.1),
              painter: ShelfPlankPainter(dark: dark),
            ),
          ],
        ),
      ),
    );
  }
}

/// A flower, a bush and a tree at different stages.
class GardenScene extends StatelessWidget {
  const GardenScene({super.key, this.height = 140});

  final double height;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        height: height,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            PlantView(
              type: PlantType.flower,
              growth: 4,
              semanticLabel: '',
              size: height * 0.7,
            ),
            PlantView(
              type: PlantType.tree,
              growth: 4,
              semanticLabel: '',
              size: height,
            ),
            PlantView(
              type: PlantType.bush,
              growth: 2,
              semanticLabel: '',
              size: height * 0.7,
            ),
          ],
        ),
      ),
    );
  }
}

/// Three friends' avatars around a little heart.
class FriendsScene extends StatelessWidget {
  const FriendsScene({super.key, this.height = 140});

  final double height;

  @override
  Widget build(BuildContext context) {
    final r = height * 0.2;
    return ExcludeSemantics(
      child: SizedBox(
        height: height,
        width: height * 1.6,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              left: 0,
              bottom: height * 0.1,
              child: NameAvatar(name: 'Ana Lima', radius: r),
            ),
            Positioned(
              top: 0,
              child: NameAvatar(name: 'Leo', radius: r * 1.15),
            ),
            Positioned(
              right: 0,
              bottom: height * 0.1,
              child: NameAvatar(name: 'Mia Sol', radius: r),
            ),
            Positioned(
              bottom: 0,
              child: Icon(
                Icons.favorite_rounded,
                color: BrandColors.terracotta,
                size: r * 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small round badge with an icon, in a brand color (Help sections).
class HelpBadge extends StatelessWidget {
  const HelpBadge({super.key, required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final onColor =
        ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? BrandColors.paper
        : BrandColors.espresso;
    return ExcludeSemantics(
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon, color: onColor, size: 24),
      ),
    );
  }
}
