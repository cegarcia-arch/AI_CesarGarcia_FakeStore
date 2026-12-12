import 'dart:io';

import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:ai_cesar_garcia_fakestore/services/favoritos_repositorio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() {
  test('crea, lee, edita y elimina un favorito persistido', () async {
    final carpeta = Directory.systemTemp.createTempSync('favoritos_test_');
    Hive.init(carpeta.path);
    try {
      var caja = await Hive.openBox<Map>('favoritos_prueba');
      var repositorio = FavoritosRepositorio(caja);
      const producto = Producto(
        id: 12,
        titulo: 'Mochila',
        precio: 20,
        descripcion: 'Mochila azul',
        categoria: 'bolsos',
        imagen: 'https://ejemplo.test/mochila.png',
      );

      await repositorio.agregar(producto);
      expect(repositorio.listar().single.producto.titulo, 'Mochila');
      await repositorio.actualizarNota(12, 'Para viajar');
      expect(repositorio.obtener(12)?.nota, 'Para viajar');

      await caja.close();
      caja = await Hive.openBox<Map>('favoritos_prueba');
      repositorio = FavoritosRepositorio(caja);
      expect(repositorio.obtener(12)?.nota, 'Para viajar');

      await repositorio.eliminar(12);
      expect(repositorio.listar(), isEmpty);
      await caja.close();
      caja = await Hive.openBox<Map>('favoritos_prueba');
      expect(FavoritosRepositorio(caja).obtener(12), isNull);
    } finally {
      await Hive.close();
      carpeta.deleteSync(recursive: true);
    }
  });
}
