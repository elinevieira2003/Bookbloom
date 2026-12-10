import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/palette.dart';
import '../../core/utils/motion.dart';
import '../../l10n/generated/app_localizations.dart';

/// 5 stars with half-star support: tap or drag across them (spec §8.3).
/// The touched star does a small bounce (spec §12).
class StarRating extends StatefulWidget {
  const StarRating({
    super.key,
    required this.rating,
    required this.onChanged,
    this.size = 40,
  });

  final double? rating;
  final ValueChanged<double> onChanged;
  final double size;

  @override
  State<StarRating> createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {
  double? _dragValue;
  int _bounceKey = 0;

  double _valueAt(double dx, double width) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final x = (rtl ? width - dx : dx).clamp(0, width);
    final raw = x / width * 5;
    return ((raw * 2).ceil() / 2).clamp(0.5, 5.0);
  }

  void _commit(double v) {
    HapticFeedback.selectionClick();
    setState(() {
      _dragValue = null;
      _bounceKey++;
    });
    widget.onChanged(v);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final value = _dragValue ?? widget.rating ?? 0;
    final width = widget.size * 5;
    return Semantics(
      label: l10n.ratingLabel,
      value: widget.rating == null
          ? l10n.notRated
          : l10n.ratingValue(widget.rating!.toString()),
      increasedValue: l10n.ratingValue(
        ((widget.rating ?? 0) + 0.5).clamp(0.5, 5).toString(),
      ),
      decreasedValue: l10n.ratingValue(
        ((widget.rating ?? 1) - 0.5).clamp(0.5, 5).toString(),
      ),
      onIncrease: () => _commit(((widget.rating ?? 0) + 0.5).clamp(0.5, 5)),
      onDecrease: () => _commit(((widget.rating ?? 1) - 0.5).clamp(0.5, 5)),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: (d) => _commit(_valueAt(d.localPosition.dx, width)),
        onHorizontalDragUpdate: (d) =>
            setState(() => _dragValue = _valueAt(d.localPosition.dx, width)),
        onHorizontalDragEnd: (_) {
          if (_dragValue != null) _commit(_dragValue!);
        },
        child: SizedBox(
          width: width,
          height: widget.size,
          child: Row(
            children: [
              for (var i = 0; i < 5; i++)
                _Star(
                  key: ValueKey(
                    'star-$i-${value.ceil() == i + 1 ? _bounceKey : 0}',
                  ),
                  fill: (value - i).clamp(0, 1).toDouble(),
                  size: widget.size,
                  bounce: value.ceil() == i + 1 && _bounceKey > 0,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Star extends StatelessWidget {
  const _Star({
    super.key,
    required this.fill,
    required this.size,
    this.bounce = false,
  });

  final double fill;
  final double size;
  final bool bounce;

  @override
  Widget build(BuildContext context) {
    final empty = Theme.of(context).colorScheme.outline;
    final icon = fill >= 1
        ? Icons.star_rounded
        : fill >= 0.5
        ? Icons.star_half_rounded
        : Icons.star_outline_rounded;
    final star = Icon(
      icon,
      size: size,
      color: fill > 0 ? BrandColors.mustard : empty,
    );
    if (!bounce) return star;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.35, end: 1),
      duration: motion(context, kMedium),
      curve: Curves.elasticOut,
      builder: (_, s, child) => Transform.scale(scale: s, child: child),
      child: star,
    );
  }
}

/// Small read-only stars, e.g. "★★★★½" in lists.
class StarsDisplay extends StatelessWidget {
  const StarsDisplay({super.key, required this.rating, this.size = 16});

  final double rating;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.ratingValue(rating.toString()),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 5; i++)
            Icon(
              rating - i >= 1
                  ? Icons.star_rounded
                  : rating - i >= 0.5
                  ? Icons.star_half_rounded
                  : Icons.star_outline_rounded,
              size: size,
              color: rating - i > 0
                  ? BrandColors.mustard
                  : Theme.of(context).colorScheme.outlineVariant,
            ),
        ],
      ),
    );
  }
}

/// Favorite toggle that "pops" when turned on (spec §12).
class HeartButton extends StatefulWidget {
  const HeartButton({
    super.key,
    required this.favorite,
    required this.onChanged,
    this.size = 32,
  });

  final bool favorite;
  final ValueChanged<bool> onChanged;
  final double size;

  @override
  State<HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<HeartButton> {
  int _pops = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final icon = Icon(
      widget.favorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
      size: widget.size,
      color: widget.favorite
          ? const Color(0xFFD1495B)
          : Theme.of(context).colorScheme.onSurfaceVariant,
    );
    return IconButton(
      tooltip: widget.favorite ? l10n.unfavorite : l10n.favorite,
      isSelected: widget.favorite,
      iconSize: widget.size,
      onPressed: () {
        HapticFeedback.lightImpact();
        if (!widget.favorite) setState(() => _pops++);
        widget.onChanged(!widget.favorite);
      },
      icon: _pops == 0
          ? icon
          : TweenAnimationBuilder<double>(
              key: ValueKey(_pops),
              tween: Tween(begin: 0.6, end: 1),
              duration: motion(context, kMedium),
              curve: Curves.elasticOut,
              builder: (_, s, child) => Transform.scale(scale: s, child: child),
              child: icon,
            ),
    );
  }
}
