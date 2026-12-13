import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:ai_cesar_garcia_fakestore/models/producto_es.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('muestra un producto de la API en español sin cambiar su JSON', () {
    final producto = Producto.fromJson({
      'id': 1,
      'title': 'Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops',
      'price': 109.95,
      'description': 'Your perfect pack for everyday use',
      'category': "men's clothing",
      'image': 'https://fakestoreapi.com/img/mochila.png',
    });

    expect(
      producto.tituloEnEspanol,
      'Mochila Fjallraven para portátil de 15 pulgadas',
    );
    expect(producto.categoriaEnEspanol, 'Ropa de hombre');
    expect(producto.descripcionEnEspanol, contains('Mochila de uso diario'));
    expect(producto.toJson()['title'], startsWith('Fjallraven'));
  });

  test('respeta los datos desconocidos sin atribuirles otra traducción', () {
    const producto = Producto(
      id: 21,
      titulo: 'Producto nuevo',
      precio: 5,
      descripcion: 'Descripción nueva',
      categoria: 'otra',
      imagen: '',
    );
    expect(producto.tituloEnEspanol, 'Producto nuevo');
    expect(producto.descripcionEnEspanol, 'Descripción nueva');
    expect(producto.categoriaEnEspanol, 'otra');
  });
}
