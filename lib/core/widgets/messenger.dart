import 'package:material_ui/material_ui.dart';

/// App-wide messenger so a snackbar survives a route change (e.g. the
/// "your guest books are safe" message shown right after signing in).
final GlobalKey<ScaffoldMessengerState> rootMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

/// How long a confirmation stays on screen (also with an Undo button).
const kSnackBarDuration = Duration(seconds: 3);

/// Short confirmation at the bottom. With [actionLabel] and [onAction] it
/// gets a button (e.g. Undo). It always hides after [kSnackBarDuration]:
/// `persist: false` stops a snackbar with an action from staying forever.
void showAppSnackBar(
  String message, {
  String? actionLabel,
  VoidCallback? onAction,
}) {
  rootMessengerKey.currentState
    ?..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        duration: kSnackBarDuration,
        persist: false,
        action: actionLabel != null && onAction != null
            ? SnackBarAction(label: actionLabel, onPressed: onAction)
            : null,
      ),
    );
}
