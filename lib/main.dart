import 'package:flutter/material.dart';

void main() => runApp(const CatalogoApp());

class CatalogoApp extends StatelessWidget {
  const CatalogoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de tienda',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF185C56)),
      home: Scaffold(
        appBar: AppBar(title: Text('Catálogo de tienda')),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Próximo paso: consultar y mostrar los productos de Fake Store API.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
