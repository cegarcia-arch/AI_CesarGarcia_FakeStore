# Catálogo de tienda

Proyecto de la Actividad Integradora de Programación para Dispositivos Móviles (Programación IV), Universidad Ecotec. Autor: César Leonardo García Macías (`cegarcia-arch`). Docente: Gregorio Cruz.

El proyecto está en desarrollo local. La aplicación consultará productos de [Fake Store API](https://fakestoreapi.com/) y tendrá pantallas de catálogo, detalle y favoritos. Los favoritos se guardarán con Hive y permitirán agregar, consultar, editar una nota y eliminar, para cubrir el CRUD local del tema de investigación.

## Estado actual

- Proyecto Android creado con Flutter.
- Modelo `Producto` con conversión desde y hacia JSON.
- Servicio HTTP para consultar productos y manejar respuestas fallidas.
- Pantalla inicial propia; todavía no presenta el catálogo.
- Pruebas del modelo, del servicio y de la pantalla inicial.

## Ejecutar en local

Se necesita Flutter con el entorno de Android configurado. Desde la raíz del proyecto:

```bash
flutter pub get
flutter run
```

Para revisar el código:

```bash
flutter analyze
flutter test
```

## Próximas etapas

1. Crear la lista dinámica de productos con estados de carga, error y reintento.
2. Añadir la pantalla de detalle y pasarle un producto mediante `Navigator`.
3. Añadir favoritos con Hive y verificar su persistencia al cerrar y abrir.
4. Crear el formulario de búsqueda con dos reglas de validación.
5. Documentar la investigación con código explicado, dificultades y tres fuentes; registrar capturas reales.
6. Completar la colaboración, los enlaces de APK o video y el informe PDF cuando existan las evidencias.

## Uso de IA

Se ha usado Codex como apoyo para crear la estructura inicial, proponer el modelo y el servicio HTTP, y revisar pruebas. Esta información se ampliará en la declaración firmada del informe. El código y la explicación deben ser revisados y adaptados por el estudiante antes de la entrega.
