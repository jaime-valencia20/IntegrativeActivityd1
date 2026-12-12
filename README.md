# Recetario

App Flutter para buscar recetas en TheMealDB y guardar las favoritas en el dispositivo.

## Autor
- Nombre: Jaime Eduardo Valencia Bosquez
- GitHub: [tu usuario]
- Asignatura: Programación para Dispositivos Móviles (Programación IV)
- Docente: Gregorio Cruz
- Colaboradores: [compañero 1], [compañero 2]

## Capturas
[inicio, detalle, favoritos, carga y error]

## Funcionalidades
- Búsqueda de recetas con validación del formulario
- Lista dinámica y pantalla de detalle con ingredientes y preparación
- Favoritos que se guardan al cerrar la app
- Indicador de carga, mensaje de error y botón de reintento
- Animación Hero entre la lista y el detalle

## Tecnologías
Flutter, Dart, http, provider, shared_preferences.

## Ejecutar
    git clone [url del repo]
    cd recetario
    flutter pub get
    flutter run

## Investigación: Provider
**Problema:** compartir los favoritos entre pantallas sin pasar datos ni encadenar setState.

**Instalación:** `flutter pub add provider` y `ChangeNotifierProvider` en `main.dart`.

**Código:**

    final saved = context.watch<FavoritesProvider>().isFavorite(meal.id);
    context.read<FavoritesProvider>().toggle(meal);

`watch` redibuja el widget cuando cambian los favoritos; `read` solo ejecuta una acción. `toggle` llama a `notifyListeners()` y guarda en shared_preferences.

**Dificultades:** [escribe las tuyas]

**Fuentes:**
- https://pub.dev/packages/provider
- https://docs.flutter.dev/data-and-backend/state-mgmt/simple
- https://pub.dev/packages/shared_preferences

## Colaboración
[PR recibidos y autores]

## Pruebas
`flutter test` ejecuta 4 pruebas unitarias (modelo y favoritos) y 1 de widget (validación del buscador).

## Uso de IA
Claude (Anthropic) me ayudo con el borrador de este README y la revisión para corregir ciertos bugs y errores.

## APK
[enlace a Releases]
