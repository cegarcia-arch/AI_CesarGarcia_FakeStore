import 'package:ai_cesar_garcia_fakestore/screens/catalogo_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() => runApp(const CatalogoApp());

class CatalogoApp extends StatelessWidget {
  const CatalogoApp({super.key, this.cliente});

  final http.Client? cliente;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de tienda',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF185C56)),
      home: CatalogoScreen(cliente: cliente),
    );
  }
}
