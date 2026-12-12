import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:ai_cesar_garcia_fakestore/services/catalogo_servicio.dart';
import 'package:ai_cesar_garcia_fakestore/services/favoritos_repositorio.dart';
import 'package:ai_cesar_garcia_fakestore/screens/detalle_screen.dart';
import 'package:ai_cesar_garcia_fakestore/screens/favoritos_screen.dart';
import 'package:ai_cesar_garcia_fakestore/widgets/producto_tarjeta.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key, this.cliente, this.favoritos});

  final http.Client? cliente;
  final FavoritosRepositorio? favoritos;

  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  late final http.Client _cliente;
  late Future<List<Producto>> _productos;

  @override
  void initState() {
    super.initState();
    _cliente = widget.cliente ?? http.Client();
    _productos = CatalogoServicio(_cliente).obtenerProductos();
  }

  @override
  void dispose() {
    if (widget.cliente == null) _cliente.close();
    super.dispose();
  }

  void _reintentar() {
    setState(() {
      _productos = CatalogoServicio(_cliente).obtenerProductos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de tienda'),
        actions: [
          if (widget.favoritos != null)
            IconButton(
              tooltip: 'Mis favoritos',
              icon: const Icon(Icons.favorite),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => FavoritosScreen(favoritos: widget.favoritos!),
                ),
              ),
            ),
        ],
      ),
      body: FutureBuilder<List<Producto>>(
        future: _productos,
        builder: (context, resultado) {
          if (resultado.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (resultado.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('No se pudieron cargar los productos.'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: _reintentar,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final productos = resultado.data ?? [];
          if (productos.isEmpty) {
            return const Center(child: Text('No hay productos disponibles.'));
          }
          return ListView.builder(
            itemCount: productos.length,
            itemBuilder: (context, indice) => ProductoTarjeta(
              producto: productos[indice],
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => DetalleScreen(
                    producto: productos[indice],
                    favoritos: widget.favoritos,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
