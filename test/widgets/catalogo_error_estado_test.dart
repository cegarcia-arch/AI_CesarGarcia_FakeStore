import 'package:ai_cesar_garcia_fakestore/widgets/catalogo_error_estado.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('muestra mensaje claro, detalle y ejecuta el reintento', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var reintentos = 0;

    try {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CatalogoErrorEstado(
              detalle: 'La tienda respondió con error 503.',
              onReintentar: () => reintentos++,
            ),
          ),
        ),
      );

      expect(find.text('No se pudieron cargar los productos.'), findsOneWidget);
      expect(find.text('La tienda respondió con error 503.'), findsOneWidget);
      expect(find.byIcon(Icons.cloud_off_outlined), findsOneWidget);
      expect(
        find.bySemanticsLabel('Reintentar cargar el catálogo'),
        findsOneWidget,
      );

      final tamanoBoton = tester.getSize(find.byType(FilledButton));
      expect(tamanoBoton.height, greaterThanOrEqualTo(48));

      await tester.tap(find.text('Reintentar'));
      await tester.pump();
      expect(reintentos, 1);
    } finally {
      semantics.dispose();
    }
  });

  testWidgets('usa mensaje de respaldo cuando no se recibe detalle', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CatalogoErrorEstado(onReintentar: () {}),
        ),
      ),
    );

    expect(
      find.text('Revisa tu conexión a internet e intenta nuevamente.'),
      findsOneWidget,
    );
  });
}
