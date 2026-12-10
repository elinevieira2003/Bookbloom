import 'package:bookbloom/core/widgets/messenger.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  testWidgets('a confirmation with Undo hides after 3 seconds', (tester) async {
    await pumpApp(tester);
    showAppSnackBar('Dune is on Read', actionLabel: 'Undo', onAction: () {});
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Dune is on Read'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
  });
}
