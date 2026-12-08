import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('convierte números de la API y admite calificación ausente', () {
    final producto = Producto.fromJson({
      'id': 4,
      'title': 'Mochila',
      'price': 12,
      'description': 'Para llevar objetos',
      'category': 'accesorios',
      'image': 'https://ejemplo.test/mochila.png',
    });

    expect(producto.precio, 12.0);
    expect(producto.calificacion, isNull);
    expect(Producto.fromJson(producto.toJson()).titulo, 'Mochila');
  });
}
