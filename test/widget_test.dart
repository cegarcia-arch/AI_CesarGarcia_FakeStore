import 'package:ai_cesar_garcia_fakestore/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  testWidgets('muestra el nombre del proyecto', (tester) async {
    final cliente = MockClient((_) async => http.Response('[]', 200));
    await tester.pumpWidget(CatalogoApp(cliente: cliente));
    expect(find.text('Catálogo de tienda'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('No hay productos disponibles.'), findsOneWidget);
    cliente.close();
  });

  testWidgets('permite reintentar después de una respuesta fallida', (
    tester,
  ) async {
    var intentos = 0;
    final cliente = MockClient((_) async {
      intentos++;
      if (intentos == 1) return http.Response('falló', 503);
      return http.Response(
        '[{"id":1,"title":"Bolso de prueba","price":8.5,'
        '"description":"Pequeño","category":"accesorios",'
        '"image":"https://ejemplo.test/bolso.png"}]',
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });

    await tester.pumpWidget(CatalogoApp(cliente: cliente));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('No se pudieron cargar los productos.'), findsOneWidget);

    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    expect(find.text('Bolso de prueba'), findsOneWidget);
    expect(intentos, 2);
    cliente.close();
  });

  testWidgets('abre el detalle y recibe el producto elegido', (tester) async {
    final cliente = MockClient(
      (_) async => http.Response(
        '[{"id":7,"title":"Mochila roja","price":19.9,'
        '"description":"Resistente al agua","category":"bolsos",'
        '"image":"https://ejemplo.test/mochila.png"}]',
        200,
      ),
    );

    await tester.pumpWidget(CatalogoApp(cliente: cliente));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mochila roja'));
    await tester.pumpAndSettle();

    expect(find.text('Detalle del producto'), findsOneWidget);
    expect(find.text('Resistente al agua'), findsOneWidget);
    cliente.close();
  });

  testWidgets('filtra productos por categoría y permite mostrar todos', (
    tester,
  ) async {
    final cliente = MockClient(
      (_) async => http.Response(
        '[{"id":1,"title":"Anillo","price":10,'
        '"description":"Dorado","category":"jewelery",'
        '"image":"https://ejemplo.test/anillo.png"},'
        '{"id":2,"title":"Audífonos","price":20,'
        '"description":"Inalámbricos","category":"electronics",'
        '"image":"https://ejemplo.test/audifonos.png"}]',
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      ),
    );

    await tester.pumpWidget(CatalogoApp(cliente: cliente));
    await tester.pumpAndSettle();
    expect(find.text('Anillo'), findsOneWidget);
    expect(find.text('Audífonos'), findsOneWidget);

    await tester.tap(find.text('Todas las categorías'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Joyería').last);
    await tester.pumpAndSettle();
    expect(find.text('Anillo'), findsOneWidget);
    expect(find.text('Audífonos'), findsNothing);

    await tester.tap(find.text('Joyería'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Todas las categorías').last);
    await tester.pumpAndSettle();
    expect(find.text('Audífonos'), findsOneWidget);
    cliente.close();
  });
}
