import 'package:ai_cesar_garcia_fakestore/services/catalogo_servicio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('consulta productos y transforma la respuesta JSON', () async {
    final cliente = MockClient((pedido) async {
      expect(pedido.url.toString(), 'https://fakestoreapi.com/products');
      return http.Response(
        '[{"id":1,"title":"Bolso","price":8.5,'
        '"description":"Pequeño","category":"accesorios",'
        '"image":"https://ejemplo.test/bolso.png"}]',
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });

    final productos = await CatalogoServicio(cliente).obtenerProductos();
    expect(productos.single.titulo, 'Bolso');
    expect(productos.single.precio, 8.5);
    cliente.close();
  });

  test('informa cuando la API devuelve un error', () async {
    final cliente = MockClient((_) async => http.Response('error', 503));

    await expectLater(
      CatalogoServicio(cliente).obtenerProductos(),
      throwsA(
        isA<CatalogoException>().having(
          (e) => e.mensaje,
          'mensaje',
          contains('error 503'),
        ),
      ),
    );
    cliente.close();
  });

  test('informa con mensaje claro cuando falla la conexión', () async {
    final cliente = MockClient(
      (_) async => throw http.ClientException('Sin red'),
    );

    await expectLater(
      CatalogoServicio(cliente).obtenerProductos(),
      throwsA(
        isA<CatalogoException>().having(
          (e) => e.mensaje,
          'mensaje',
          contains('No se pudo conectar con la tienda'),
        ),
      ),
    );
    cliente.close();
  });

  test('informa cuando la respuesta JSON no tiene formato válido', () async {
    final cliente = MockClient((_) async => http.Response('no-es-json', 200));

    await expectLater(
      CatalogoServicio(cliente).obtenerProductos(),
      throwsA(
        isA<CatalogoException>().having(
          (e) => e.mensaje,
          'mensaje',
          contains('formato válido'),
        ),
      ),
    );
    cliente.close();
  });

  test(
    'informa cuando la API devuelve un objeto en lugar de una lista',
    () async {
      final cliente = MockClient((_) async => http.Response('{}', 200));

      await expectLater(
        CatalogoServicio(cliente).obtenerProductos(),
        throwsA(
          isA<CatalogoException>().having(
            (e) => e.mensaje,
            'mensaje',
            'La tienda envió un formato inesperado: se esperaba una lista de productos.',
          ),
        ),
      );
      cliente.close();
    },
  );
}
