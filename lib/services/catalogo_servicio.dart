import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:http/http.dart' as http;

class CatalogoException implements Exception {
  const CatalogoException(this.mensaje);

  final String mensaje;

  @override
  String toString() => mensaje;
}

class CatalogoServicio {
  CatalogoServicio(this.cliente);

  final http.Client cliente;

  Future<List<Producto>> obtenerProductos() async {
    final http.Response respuesta;
    try {
      respuesta = await cliente
          .get(Uri.https('fakestoreapi.com', '/products'))
          .timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw const CatalogoException(
        'La conexión tardó demasiado. Verifica tu internet e intenta nuevamente.',
      );
    } on SocketException {
      throw const CatalogoException(
        'No hay conexión a internet. Conéctate a una red e intenta de nuevo.',
      );
    } on http.ClientException {
      throw const CatalogoException(
        'No se pudo conectar con la tienda. Revisa tu conexión e intenta de nuevo.',
      );
    }

    if (respuesta.statusCode != 200) {
      throw CatalogoException(
        'La tienda respondió con error ${respuesta.statusCode}. Intenta nuevamente en unos momentos.',
      );
    }

    try {
      final datos = jsonDecode(utf8.decode(respuesta.bodyBytes));
      if (datos is! List<dynamic>) {
        throw const CatalogoException(
          'La tienda envió un formato inesperado: se esperaba una lista de productos.',
        );
      }
      return datos
          .map((dato) => Producto.fromJson(dato as Map<String, dynamic>))
          .toList();
    } on FormatException {
      throw const CatalogoException(
        'Los datos recibidos de la tienda no tienen un formato válido.',
      );
    }
  }
}
