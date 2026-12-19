import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:clase_06/main.dart';

void main() {
  testWidgets('muestra el catálogo y avisa al agregar un producto', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Catalogo'), findsOneWidget);
    expect(find.text('Teclado'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
    await tester.pump();

    expect(find.text('Teclado agregado'), findsOneWidget);
  });
}
