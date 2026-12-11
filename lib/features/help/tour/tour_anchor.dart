import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Marks a widget the guided tour can point at, by [id].
///
/// The same id may be mounted more than once (e.g. a tab kept alive in the
/// background); the tour picks the one that is on screen.
class TourAnchor extends StatefulWidget {
  const TourAnchor({super.key, required this.id, required this.child});

  final String id;
  final Widget child;

  /// Mounted anchors, by id.
  static final Map<String, List<BuildContext>> _mounted = {};

  /// The visible anchor for [id], if any.
  static BuildContext? find(String id) {
    for (final ctx in (_mounted[id] ?? const <BuildContext>[]).reversed) {
      if (ctx.mounted && _isVisible(ctx)) return ctx;
    }
    return null;
  }

  static bool _isVisible(BuildContext ctx) {
    final box = ctx.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return false;
    if (box.size.isEmpty) return false;
    RenderObject? p = box;
    while (p != null) {
      if (p is RenderOffstage && p.offstage) return false;
      p = p.parent;
    }
    return true;
  }

  /// [id]'s rectangle in global coordinates, if it is on screen.
  static Rect? rectOf(String id) {
    final ctx = find(id);
    final box = ctx?.findRenderObject();
    if (box is! RenderBox) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  @override
  State<TourAnchor> createState() => _TourAnchorState();
}

class _TourAnchorState extends State<TourAnchor> {
  late String _id = widget.id;

  @override
  void initState() {
    super.initState();
    (TourAnchor._mounted[_id] ??= []).add(context);
  }

  @override
  void didUpdateWidget(TourAnchor old) {
    super.didUpdateWidget(old);
    if (old.id != widget.id) {
      TourAnchor._mounted[_id]?.remove(context);
      _id = widget.id;
      (TourAnchor._mounted[_id] ??= []).add(context);
    }
  }

  @override
  void dispose() {
    TourAnchor._mounted[_id]?.remove(context);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
