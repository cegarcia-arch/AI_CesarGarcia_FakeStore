import 'dart:convert';

import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:http/http.dart' as http;

class CatalogoServicio {
  CatalogoServicio(this.cliente);

  final http.Client cliente;

  Future<List<Producto>> obtenerProductos() async {
    final respuesta = await cliente
        .get(Uri.https('fakestoreapi.com', '/products'))
        .timeout(const Duration(seconds: 15));

    if (respuesta.statusCode != 200) {
      throw Exception('La tienda respondió con error ${respuesta.statusCode}.');
    }

    final datos = jsonDecode(utf8.decode(respuesta.bodyBytes)) as List<dynamic>;
    return datos
        .map((dato) => Producto.fromJson(dato as Map<String, dynamic>))
        .toList();
  }
}
