import 'package:ai_cesar_garcia_fakestore/models/favorito.dart';
import 'package:ai_cesar_garcia_fakestore/models/producto.dart';
import 'package:ai_cesar_garcia_fakestore/models/producto_es.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

class FavoritosRepositorio extends ChangeNotifier {
  FavoritosRepositorio(this._caja);

  final Box<Map> _caja;

  List<Favorito> listar() =>
      _caja.values.map((datos) => Favorito.fromMap(datos)).toList()..sort(
        (a, b) =>
            a.producto.tituloEnEspanol.compareTo(b.producto.tituloEnEspanol),
      );

  Favorito? obtener(int id) {
    final datos = _caja.get(id);
    return datos == null ? null : Favorito.fromMap(datos);
  }

  bool contiene(int id) => _caja.containsKey(id);

  Future<void> agregar(Producto producto) async {
    if (contiene(producto.id)) return;
    await _caja.put(
      producto.id,
      Favorito(producto: producto, nota: '').toMap(),
    );
    notifyListeners();
  }

  Future<void> actualizarNota(int id, String nota) async {
    final favorito = obtener(id);
    if (favorito == null) throw StateError('El producto no está en favoritos');
    await _caja.put(
      id,
      Favorito(producto: favorito.producto, nota: nota).toMap(),
    );
    notifyListeners();
  }

  Future<void> eliminar(int id) async {
    if (!contiene(id)) return;
    await _caja.delete(id);
    notifyListeners();
  }
}
