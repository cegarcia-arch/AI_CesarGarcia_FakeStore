import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:ai_cesar_garcia_fakestore/services/favoritos_repositorio.dart';
import 'package:flutter/material.dart';

class DetalleScreen extends StatelessWidget {
  const DetalleScreen({super.key, required this.producto, this.favoritos});

  final Producto producto;
  final FavoritosRepositorio? favoritos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del producto')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SizedBox(
            height: 220,
            child: Image.network(
              producto.imagen,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const Icon(Icons.image_not_supported),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            producto.titulo,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            producto.categoria,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '\$${producto.precio.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          if (producto.calificacion != null) ...[
            const SizedBox(height: 8),
            Text(
              'Calificación: ${producto.calificacion!.toStringAsFixed(1)}/5',
            ),
          ],
          const SizedBox(height: 20),
          Text(producto.descripcion),
        ],
      ),
    );
  }
}
