import 'package:flutter/widgets.dart';

/// Layout size classes (spec §13).
enum WindowSize { compact, medium, expanded }

WindowSize windowSizeOf(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  if (width < 600) return WindowSize.compact;
  if (width <= 1024) return WindowSize.medium;
  return WindowSize.expanded;
}

/// Max content width on large screens.
const double kMaxContentWidth = 1200;
