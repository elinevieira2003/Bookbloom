import 'package:flutter/widgets.dart';

/// [d], or zero when the person asked for reduced motion (spec §10.10, §12).
Duration motion(BuildContext context, Duration d) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false ? Duration.zero : d;

const kShort = Duration(milliseconds: 200);
const kMedium = Duration(milliseconds: 300);
const kLong = Duration(milliseconds: 400);
