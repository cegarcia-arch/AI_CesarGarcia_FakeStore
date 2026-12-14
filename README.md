# Catálogo de tienda

Aplicación móvil en Flutter para explorar productos de [Fake Store API](https://fakestoreapi.com/), buscar por nombre y guardar favoritos con una nota personal. Los favoritos se conservan en el dispositivo aunque se cierre la aplicación.

- **Autor:** César Leonardo García Macías ([cegarcia-arch](https://github.com/cegarcia-arch))
- **Asignatura:** Programación para Dispositivos Móviles (Programación IV) · Universidad Ecotec
- **Docente:** Gregorio Cruz

## Así se ve

| Catálogo | Detalle | Favoritos |
| --- | --- | --- |
| ![Lista de productos](docs/capturas/catalogo.png) | ![Detalle de un producto](docs/capturas/detalle.png) | ![Favoritos con nota](docs/capturas/favoritos.png) |

## Qué puedes hacer

- Ver el catálogo y abrir el detalle de cada producto.
- Buscar productos por nombre. Si la búsqueda está vacía o tiene menos de dos caracteres, la app muestra un aviso.
- Filtrar el catálogo por categoría y volver a mostrar todas las categorías desde el selector.
- Volver a intentar la carga cuando falla la conexión.
- Agregar o quitar favoritos y escribir una nota para cada uno. La lista y las notas siguen disponibles al volver a abrir la app en el mismo dispositivo.

## Tecnologías

| Tecnología | Uso en el proyecto |
| --- | --- |
| Flutter y Dart | Interfaz, navegación y modelos de datos. |
| `http` | Consulta asíncrona de productos a la API REST. |
| `hive_flutter` | Almacenamiento local de favoritos y notas. |

El código está separado en `lib/models/` (datos), `lib/services/` (API y almacenamiento), `lib/screens/` (pantallas) y `lib/widgets/` (componentes reutilizables).

## Instalación y ejecución

Necesitas **Git**, **Flutter con el entorno Android configurado** y un **emulador Android o un teléfono con depuración USB**. Puedes comprobar la instalación y los dispositivos disponibles con `flutter doctor` y `flutter devices`.

Abre una terminal en Windows o Linux y ejecuta:

```bash
git clone https://github.com/cegarcia-arch/AI_CesarGarcia_FakeStore.git
cd AI_CesarGarcia_FakeStore
flutter pub get
flutter run
```

Si Flutter muestra más de un dispositivo, elige el Android donde quieres abrir la app. Se necesita Internet para cargar productos; los favoritos ya guardados se pueden consultar sin conexión. Para comprobar el código localmente:

```bash
flutter analyze
flutter test
```

## Investigación aplicada: favoritos con Hive

**Problema.** La API entrega productos, pero no recuerda cuáles le interesan a cada persona. Hive permite guardar esa selección y sus notas en el dispositivo. Se usa el identificador del producto como clave y sus datos junto con la nota como valor.

**Instalación y configuración.** El paquete se agrega con `flutter pub add hive_flutter` (ya figura en `pubspec.yaml`). En `main.dart`, la app inicializa Hive y abre la caja `favoritos` antes de mostrar la primera pantalla. `FavoritosRepositorio` concentra las operaciones para agregar, consultar, editar y eliminar favoritos.

**Ejemplo: actualizar una nota.**

```dart
Future<void> actualizarNota(int id, String nota) async {
  final favorito = obtener(id);
  if (favorito == null) throw StateError('El producto no está en favoritos');
  await _caja.put(
    id,
    Favorito(producto: favorito.producto, nota: nota).toMap(),
  );
  notifyListeners();
}
```

`obtener` busca el favorito, `put` guarda el nuevo valor bajo la misma clave y `notifyListeners` actualiza la pantalla. Las otras operaciones del repositorio completan el CRUD.

**Dificultad técnica.** Hive devuelve un `Map` dinámico. Al leerlo, `Favorito.fromMap` convierte los datos a `Map<String, dynamic>` para reconstruir el producto. La persistencia se comprueba en `test/services/favoritos_repositorio_test.dart`, que cierra y vuelve a abrir la caja.

**Fuentes técnicas:**

1. [Hive en pub.dev](https://pub.dev/packages/hive).
2. [hive_flutter en pub.dev](https://pub.dev/packages/hive_flutter).
3. [Flutter: elegir una base de datos para una app](https://docs.flutter.dev/data-and-backend/persistence/choose-a-database).
