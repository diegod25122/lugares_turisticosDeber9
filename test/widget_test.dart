import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:sitios_turisticos/datos/sitios_data.dart';
import 'package:sitios_turisticos/main.dart';
import 'package:sitios_turisticos/widgets/title_section.dart';

void main() {
  test('hay 10 sitios turísticos', () {
    expect(sitios.length, 10);
  });

  testWidgets('la estrella suma y resta un favorito', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Volcán Chimborazo'), findsOneWidget);
    expect(find.text('42'), findsNothing);

    // Estrella de la primera tarjeta (Chimborazo)
    Finder estrella(IconData icono) => find.descendant(
          of: find.byType(TitleSection).first,
          matching: find.byIcon(icono),
        );

    await tester.tap(estrella(Icons.star_border));
    await tester.pump();
    expect(find.text('42'), findsOneWidget);

    await tester.tap(estrella(Icons.star));
    await tester.pump();
    expect(find.text('42'), findsNothing);
  });

  testWidgets('la flecha pasa al siguiente sitio', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byTooltip('Siguiente'));
    await tester.pumpAndSettle();

    expect(find.text('Centro Histórico de Quito'), findsWidgets);
  });
}
