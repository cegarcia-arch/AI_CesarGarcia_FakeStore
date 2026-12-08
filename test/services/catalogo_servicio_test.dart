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
      throwsA(isA<Exception>()),
    );
    cliente.close();
  });
}
