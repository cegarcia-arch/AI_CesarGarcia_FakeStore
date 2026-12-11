import 'package:ai_cesar_garcia_fakestore/models/producto.dart';

class Favorito {
  const Favorito({required this.producto, required this.nota});

  final Producto producto;
  final String nota;

  factory Favorito.fromMap(Map<dynamic, dynamic> datos) => Favorito(
    producto: Producto.fromJson(Map<String, dynamic>.from(datos['producto'] as Map)),
    nota: datos['nota'] as String? ?? '',
  );

  Map<String, dynamic> toMap() => {
    'producto': producto.toJson(),
    'nota': nota,
  };
}
