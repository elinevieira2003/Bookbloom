import 'package:material_ui/material_ui.dart';

/// App-wide messenger so a snackbar survives a route change (e.g. the
/// "your guest books are safe" message shown right after signing in).
final GlobalKey<ScaffoldMessengerState> rootMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

void showAppSnackBar(String message) {
  rootMessengerKey.currentState
    ?..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
