import 'package:ai_cesar_garcia_fakestore/main.dart';
import 'package:ai_cesar_garcia_fakestore/services/favoritos_repositorio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const respuesta =
    '['
    '{"id":1,"title":"Mochila azul","price":20,'
    '"description":"Para viajar","category":"bolsos",'
    '"image":"https://ejemplo.test/mochila.png"},'
    '{"id":2,"title":"Camisa verde","price":12,'
    '"description":"Algodon","category":"ropa",'
    '"image":"https://ejemplo.test/camisa.png"}'
    ']';

// El flujo de pantalla no necesita abrir archivos; la persistencia real de Hive
// se comprueba por separado en favoritos_repositorio_test.dart.
class _CajaFavoritosFalsa implements Box<Map> {
  final Map<dynamic, Map> _datos = {};

  @override
  Iterable<Map> get values => _datos.values;

  @override
  bool containsKey(dynamic key) => _datos.containsKey(key);

  @override
  Map? get(dynamic key, {Map? defaultValue}) => _datos[key] ?? defaultValue;

  @override
  Future<void> put(dynamic key, Map value) async {
    _datos[key] = value;
  }

  @override
  Future<void> delete(dynamic key) async {
    _datos.remove(key);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('valida la búsqueda y filtra el catálogo', (tester) async {
    final cliente = MockClient((_) async => http.Response(respuesta, 200));
    await tester.pumpWidget(CatalogoApp(cliente: cliente));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Buscar'));
    await tester.pump();
    expect(find.text('Escribe un producto'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'M');
    await tester.tap(find.byTooltip('Buscar'));
    await tester.pump();
    expect(find.text('Usa al menos 2 caracteres'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Moch');
    await tester.tap(find.byTooltip('Buscar'));
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    expect(find.text('Mochila azul'), findsOneWidget);
    expect(find.text('Camisa verde'), findsNothing);

    await tester.tap(find.byTooltip('Limpiar búsqueda'));
    await tester.pumpAndSettle();
    expect(find.text('Camisa verde'), findsOneWidget);
    cliente.close();
  });

  testWidgets('busca en español aunque la API envíe el nombre en inglés', (
    tester,
  ) async {
    final cliente = MockClient(
      (_) async => http.Response(
        '[{"id":1,"title":"Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops",'
        '"price":109.95,"description":"Backpack","category":"men\'s clothing",'
        '"image":"https://ejemplo.test/mochila.png"}]',
        200,
      ),
    );
    await tester.pumpWidget(CatalogoApp(cliente: cliente));
    await tester.pumpAndSettle();
    expect(
      find.text('Mochila Fjallraven para portátil de 15 pulgadas'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextFormField), 'mochila');
    await tester.tap(find.byTooltip('Buscar'));
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    expect(
      find.text('Mochila Fjallraven para portátil de 15 pulgadas'),
      findsOneWidget,
    );
    cliente.close();
  });

  testWidgets('guarda una nota y muestra el favorito en su pantalla', (
    tester,
  ) async {
    final cliente = MockClient((_) async => http.Response(respuesta, 200));
    final favoritos = FavoritosRepositorio(_CajaFavoritosFalsa());
    try {
      await tester.pumpWidget(
        CatalogoApp(cliente: cliente, favoritos: favoritos),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mochila azul'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Agregar a favoritos'));
      await tester.tap(find.text('Agregar a favoritos'));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pumpAndSettle();
      expect(favoritos.contiene(1), isTrue);

      await tester.ensureVisible(find.byType(TextFormField));
      await tester.enterText(find.byType(TextFormField), 'Me gusta');
      await tester.ensureVisible(find.text('Guardar nota'));
      await tester.tap(find.text('Guardar nota'));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pumpAndSettle();
      expect(favoritos.obtener(1)?.nota, 'Me gusta');

      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Mis favoritos'));
      await tester.pumpAndSettle();
      expect(find.text('Nota: Me gusta'), findsOneWidget);
    } finally {
      await tester.pumpWidget(const SizedBox.shrink());
      cliente.close();
      favoritos.dispose();
    }
  });
}
