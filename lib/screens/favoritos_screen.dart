import 'package:ai_cesar_garcia_fakestore/screens/detalle_screen.dart';
import 'package:ai_cesar_garcia_fakestore/services/favoritos_repositorio.dart';
import 'package:ai_cesar_garcia_fakestore/widgets/producto_tarjeta.dart';
import 'package:flutter/material.dart';

class FavoritosScreen extends StatelessWidget {
  const FavoritosScreen({super.key, required this.favoritos});

  final FavoritosRepositorio favoritos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis favoritos')),
      body: ListenableBuilder(
        listenable: favoritos,
        builder: (context, _) {
          final elementos = favoritos.listar();
          if (elementos.isEmpty) {
            return const Center(child: Text('Aún no tienes favoritos.'));
          }
          return ListView.builder(
            itemCount: elementos.length,
            itemBuilder: (context, indice) {
              final favorito = elementos[indice];
              return Column(
                children: [
                  ProductoTarjeta(
                    producto: favorito.producto,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => DetalleScreen(
                          producto: favorito.producto,
                          favoritos: favoritos,
                        ),
                      ),
                    ),
                  ),
                  if (favorito.nota.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Nota: ${favorito.nota}'),
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
