import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:ai_cesar_garcia_fakestore/models/producto_es.dart';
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
  final _formulario = GlobalKey<FormState>();
  final _busqueda = TextEditingController();
  String _consulta = '';
  String? _categoria;

  @override
  void initState() {
    super.initState();
    _cliente = widget.cliente ?? http.Client();
    _productos = CatalogoServicio(_cliente).obtenerProductos();
  }

  @override
  void dispose() {
    _busqueda.dispose();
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Form(
              key: _formulario,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _busqueda,
                      decoration: const InputDecoration(
                        labelText: 'Buscar productos',
                        border: OutlineInputBorder(),
                      ),
                      validator: (valor) {
                        final texto = valor?.trim() ?? '';
                        if (texto.isEmpty) {
                          return 'Escribe un producto';
                        }
                        if (texto.length < 2) {
                          return 'Usa al menos 2 caracteres';
                        }
                        return null;
                      },
                      onFieldSubmitted: (_) => _buscar(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'Buscar',
                    onPressed: _buscar,
                    icon: const Icon(Icons.search),
                  ),
                  if (_consulta.isNotEmpty)
                    IconButton(
                      tooltip: 'Limpiar búsqueda',
                      onPressed: () => setState(() {
                        _busqueda.clear();
                        _consulta = '';
                        _formulario.currentState?.reset();
                      }),
                      icon: const Icon(Icons.clear),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Producto>>(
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

                final todos = resultado.data ?? [];
                if (todos.isEmpty) {
                  return const Center(
                    child: Text('No hay productos disponibles.'),
                  );
                }

                final categorias = <String, String>{
                  for (final producto in todos)
                    producto.categoria: producto.categoriaEnEspanol,
                };
                final categoriaActual = categorias.containsKey(_categoria)
                    ? _categoria
                    : null;
                final productos = todos
                    .where(
                      (producto) =>
                          (categoriaActual == null ||
                              producto.categoria == categoriaActual) &&
                          producto.tituloEnEspanol.toLowerCase().contains(
                            _consulta,
                          ),
                    )
                    .toList();
                final opciones = categorias.entries.toList()
                  ..sort((a, b) => a.value.compareTo(b.value));

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          const Text('Categoría:'),
                          const SizedBox(width: 12),
                          Expanded(
                            child: DropdownButton<String>(
                              isExpanded: true,
                              value: categoriaActual ?? '',
                              items: [
                                const DropdownMenuItem(
                                  value: '',
                                  child: Text('Todas las categorías'),
                                ),
                                for (final opcion in opciones)
                                  DropdownMenuItem(
                                    value: opcion.key,
                                    child: Text(opcion.value),
                                  ),
                              ],
                              onChanged: (valor) => setState(
                                () => _categoria = valor == '' ? null : valor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: productos.isEmpty
                          ? const Center(
                              child: Text('No se encontraron productos.'),
                            )
                          : ListView.builder(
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
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _buscar() {
    if (_formulario.currentState!.validate()) {
      setState(() => _consulta = _busqueda.text.trim().toLowerCase());
    }
  }
}
