import 'package:ai_cesar_garcia_fakestore/screens/catalogo_screen.dart';
import 'package:ai_cesar_garcia_fakestore/services/favoritos_repositorio.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final caja = await Hive.openBox<Map>('favoritos');
  runApp(CatalogoApp(favoritos: FavoritosRepositorio(caja)));
}

class CatalogoApp extends StatelessWidget {
  const CatalogoApp({super.key, this.cliente, this.favoritos});

  final http.Client? cliente;
  final FavoritosRepositorio? favoritos;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de tienda',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF185C56)),
      home: CatalogoScreen(cliente: cliente, favoritos: favoritos),
    );
  }
}
