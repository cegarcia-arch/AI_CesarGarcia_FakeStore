# Catálogo de tienda

Aplicación Flutter para consultar productos de [Fake Store API](https://fakestoreapi.com/), buscar en el catálogo y guardar favoritos con notas locales.

**Autor:** César Leonardo García Macías · [cegarcia-arch](https://github.com/cegarcia-arch)  
**Asignatura:** Programación para Dispositivos Móviles (Programación IV) · Universidad Ecotec  
**Docente:** Gregorio Cruz  
**Colaboradores:** pendientes de confirmar por el equipo.

## Pantallas

Capturas reales de la versión Android ejecutada en un emulador:

| Catálogo | Detalle | Favoritos con nota |
| --- | --- | --- |
| ![Catálogo de productos](docs/capturas/catalogo.png) | ![Detalle de un producto](docs/capturas/detalle.png) | ![Favorito con nota](docs/capturas/favoritos.png) |

La nota del favorito también se comprobó después de cerrar y volver a abrir la app en el emulador.

## Funcionalidades

- Consulta asíncrona de productos con `http` y conversión JSON mediante `Producto.fromJson`.
- Presentación en español de los 20 productos actuales de la API: nombres, categorías y descripciones. Se conserva el JSON original y también se busca por el nombre que aparece en pantalla.
- Lista dinámica con tarjetas personalizadas, indicador de carga, error y botón de reintento.
- Búsqueda por nombre con dos reglas: texto obligatorio y mínimo de dos caracteres.
- Navegación entre catálogo, detalle y favoritos; el producto elegido se pasa a la pantalla de detalle.
- Favoritos persistidos con Hive. Se puede agregar un producto, consultar los guardados, editar una nota y eliminarlo. Los favoritos siguen disponibles al volver a abrir la app en el mismo dispositivo.

## Tecnologías y paquetes

Flutter y Dart para la interfaz Android; `http` para la API REST; `hive_flutter` y su dependencia Hive para almacenamiento local. La estructura separa `models/`, `services/`, `screens/` y `widgets/`.

## Clonar y ejecutar

Instalar Flutter y preparar un dispositivo o emulador Android. Los comandos funcionan desde una terminal con Flutter disponible, tanto en Windows como en Linux:

```bash
git clone https://github.com/cegarcia-arch/AI_CesarGarcia_FakeStore.git
cd AI_CesarGarcia_FakeStore
flutter pub get
flutter run
```

La conexión a Internet es necesaria para cargar el catálogo; los favoritos ya guardados se consultan localmente. Para verificar el proyecto:

```bash
flutter analyze
flutter test
flutter build apk --release
```

El APK local queda en `build/app/outputs/flutter-apk/app-release.apk`. Este proyecto aún usa la firma de depuración predeterminada de Flutter para esa compilación; el archivo no se incluye en Git. El enlace público de APK o video se añadirá cuando se prepare la entrega.

## Investigación aplicada: base de datos local con Hive

**Problema:** la respuesta de la API no recuerda qué productos interesan al usuario. Guardar un favorito con una nota en el dispositivo permite recuperarlo después de cerrar y abrir la aplicación. Hive almacena pares clave-valor locales; en este proyecto la clave es el `id` del producto y el valor contiene sus datos y la nota.

**Instalación y configuración:** `flutter pub add hive_flutter`; al iniciar la app se ejecutan `Hive.initFlutter()` y `Hive.openBox<Map>('favoritos')` antes de mostrar la interfaz. La caja se entrega a `FavoritosRepositorio`.

**Fragmento clave de este proyecto:**

```dart
Future<void> actualizarNota(int id, String nota) async {
  final favorito = obtener(id);
  if (favorito == null) throw StateError('El producto no está en favoritos');
  await _caja.put(id, Favorito(producto: favorito.producto, nota: nota).toMap());
  notifyListeners();
}
```

`obtener` lee el registro; `put` reemplaza el valor de esa clave con la nota nueva; `notifyListeners` actualiza las pantallas. En el mismo repositorio, `agregar`, `listar` y `eliminar` completan el CRUD. La prueba `favoritos_repositorio_test.dart` cierra y reabre la caja para comprobar persistencia.

**Dificultades encontradas durante la implementación asistida:** el valor recuperado de Hive es un `Map` dinámico, por lo que `Favorito.fromMap` lo convierte a `Map<String, dynamic>` antes de pasarlo a `Producto.fromJson`. En pruebas de widgets, las escrituras asíncronas de Hive tuvieron que esperar a la operación real de disco antes de comprobar la actualización visible. El estudiante debe revisar y explicar estas decisiones con sus propias palabras antes de entregar.

**Fuentes técnicas para revisar:**

1. [Hive, página del paquete en pub.dev](https://pub.dev/packages/hive): concepto de caja y operaciones de lectura y escritura.
2. [hive_flutter, página del paquete en pub.dev](https://pub.dev/packages/hive_flutter): integración de Hive con Flutter.
3. [Flutter, Choose a database for your Flutter app](https://docs.flutter.dev/data-and-backend/persistence/choose-a-database): elección de almacenamiento local de clave y valor.

Esta sección es un borrador técnico asistido por IA; la investigación personal y su explicación final corresponden al estudiante, según las reglas de la actividad.

## Colaboración

Pendiente de la formación del equipo y de los aportes reales. Aquí se registrarán los dos colaboradores, los issues, los PR recibidos con sus autores, la revisión y los enlaces a los dos PR enviados. No se atribuyen aportes que aún no existen.

## Uso de IA

Se usó Codex de forma extensa para preparar código, pruebas y este borrador de README. El estudiante debe revisar, modificar y comprender el material antes de presentarlo; también debe declarar en el PDF los archivos y commits asistidos, sus instrucciones principales y los cambios que hizo. Los comentarios de revisión de PR y la declaración firmada deben ser personales.

## APK o video

Pendiente de publicar el APK en una Release de GitHub o enlazar un video de 2 a 3 minutos con todas las pantallas, carga, error y persistencia. La compilación local no equivale a una publicación.
