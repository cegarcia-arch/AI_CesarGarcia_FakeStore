import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:ai_cesar_garcia_fakestore/models/producto_es.dart';
import 'package:ai_cesar_garcia_fakestore/services/favoritos_repositorio.dart';
import 'package:flutter/material.dart';

class DetalleScreen extends StatefulWidget {
  const DetalleScreen({super.key, required this.producto, this.favoritos});

  final Producto producto;
  final FavoritosRepositorio? favoritos;

  @override
  State<DetalleScreen> createState() => _DetalleScreenState();
}

class _DetalleScreenState extends State<DetalleScreen> {
  final _formulario = GlobalKey<FormState>();
  late final TextEditingController _nota;

  @override
  void initState() {
    super.initState();
    _nota = TextEditingController(
      text: widget.favoritos?.obtener(widget.producto.id)?.nota ?? '',
    );
  }

  @override
  void dispose() {
    _nota.dispose();
    super.dispose();
  }

  Future<void> _guardarNota() async {
    if (!_formulario.currentState!.validate()) return;
    await widget.favoritos!.actualizarNota(
      widget.producto.id,
      _nota.text.trim(),
    );
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Nota guardada')));
    }
  }

  Widget _accionesFavorito() {
    final favoritos = widget.favoritos;
    if (favoritos == null) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: favoritos,
      builder: (context, _) {
        final guardado = favoritos.contiene(widget.producto.id);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              icon: Icon(guardado ? Icons.favorite : Icons.favorite_border),
              label: Text(
                guardado ? 'Quitar de favoritos' : 'Agregar a favoritos',
              ),
              onPressed: () async {
                if (guardado) {
                  await favoritos.eliminar(widget.producto.id);
                  _nota.clear();
                } else {
                  await favoritos.agregar(widget.producto);
                }
              },
            ),
            if (guardado) ...[
              const SizedBox(height: 12),
              Form(
                key: _formulario,
                child: TextFormField(
                  controller: _nota,
                  decoration: const InputDecoration(
                    labelText: 'Nota personal',
                    hintText: 'Por qué te interesa este producto',
                    border: OutlineInputBorder(),
                  ),
                  maxLength: 120,
                  validator: (valor) {
                    final nota = valor?.trim() ?? '';
                    if (nota.isEmpty) return 'Escribe una nota';
                    if (nota.length < 3) return 'Usa al menos 3 caracteres';
                    return null;
                  },
                ),
              ),
              OutlinedButton(
                onPressed: _guardarNota,
                child: const Text('Guardar nota'),
              ),
            ],
          ],
        );
      },
    );
  }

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
              widget.producto.imagen,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const Icon(Icons.image_not_supported),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            widget.producto.tituloEnEspanol,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            widget.producto.categoriaEnEspanol,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '\$${widget.producto.precio.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          if (widget.producto.calificacion != null) ...[
            const SizedBox(height: 8),
            Text(
              'Calificación: ${widget.producto.calificacion!.toStringAsFixed(1)}/5',
            ),
          ],
          const SizedBox(height: 20),
          Text(widget.producto.descripcionEnEspanol),
          const SizedBox(height: 24),
          _accionesFavorito(),
        ],
      ),
    );
  }
}
