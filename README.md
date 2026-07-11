# app-flutter-peliculas-series

Aplicación Flutter que consume APIs públicas de anime, series y películas. Permite ver el detalle de un anime con tráiler embebido de YouTube, explorar en cuadrícula un listado de series de una temporada, y buscar películas por texto.

## APIs consumidas

| API | Uso en el código | ¿Requiere API key? |
|---|---|---|
| [Jikan API](https://jikan.moe/) (`api.jikan.moe`) — API REST no oficial de MyAnimeList | Detalle de un anime individual y listado de series por temporada. Ver `lib/servicio/pelicula_servicio.dart` (`getPeliculas()`, `getSeriesLista()`). | No |
| API no oficial de búsqueda de IMDB (`imdb.iamidiotareyoutoo.com`) | Búsqueda de películas por texto. Ver `lib/servicio/pelicula_servicio.dart` (`searchMovies()`). | No |

Ambas son APIs públicas y gratuitas: no requieren API key ni token de autenticación. Ver la sección **Seguridad** más abajo.

## Stack técnico
- **Flutter** / **Dart** (SDK `^3.10.1`)
- `http` — cliente HTTP para consumir las APIs.
- `youtube_player_flutter` — reproductor embebido de YouTube.
- Arquitectura en 3 capas: `modelo/` (clases de datos) → `servicio/` (acceso HTTP) → `vistas/` (UI). Sin gestor de estado externo (usa `setState`).

## Cómo ejecutar

```bash
flutter pub get
flutter run
```

Requiere tener Flutter SDK instalado y un dispositivo/emulador conectado (o navegador vía `flutter run -d chrome`).

## Estructura del repositorio

```
app-flutter-peliculas-series/
├── lib/
│   ├── main.dart              # Punto de entrada; navegación inferior entre las 4 vistas
│   ├── modelo/                # Clases de datos (parseo JSON de las APIs)
│   │   ├── pelicula_model.dart    # Peliculas/Data — detalle de un anime (Jikan API)
│   │   ├── movie_model.dart       # MovieModel — resultado de búsqueda de películas (IMDB)
│   │   └── series_model.dart      # SeriesList/Series — listado de series (Jikan API)
│   ├── servicio/               # Capa de acceso HTTP
│   │   └── pelicula_servicio.dart # PeliculaService: getPeliculas, getSeriesLista, searchMovies
│   └── vistas/                 # Widgets de pantalla (UI)
│       ├── caratula.dart          # Portada informativa estática
│       ├── api_pelicula.dart      # Detalle de anime + reproductor de YouTube
│       ├── grid_api.dart          # Grilla de series
│       └── peliculas_vista.dart   # Buscador de películas
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── README.md
```

Cada carpeta bajo `lib/` incluye su propio `README.md` con detalle de propósito, archivos, flujo y dependencias. (Se omiten `android/`, `ios/`, `linux/`, `macos/`, `windows/`, `web/`, `.dart_tool/`, `build/` por ser scaffolding estándar de Flutter.)

## Estado actual

El proyecto es funcional. Fue limpiado recientemente de código duplicado/muerto y de una convención de nombres inconsistente que arrastraba desde su origen como ejercicio académico:

**Archivos eliminados** (confirmados sin ningún uso mediante grep exhaustivo antes de borrar):

| Archivo | Motivo |
|---|---|
| `servicio/peliculasServicios.dart` | Definía `MovieApiService.searchMovies()`, copia exacta y obsoleta de la lógica ya activa en `PeliculaService.searchMovies()`. No estaba importado en ningún lugar. |
| `servicio/MyHttpOverrides.dart` | Utilidad para omitir validación de certificados SSL que nunca llegó a conectarse (`HttpOverrides.global` nunca se asignaba). |

**Archivos renombrados** a `snake_case` (convención estándar de Dart, antes mezclaba `PascalCase`/`camelCase`):

| Original | Nuevo |
|---|---|
| `modelo/peliculasModelo.dart` | `modelo/movie_model.dart` |
| `vistas/APIPelicula.dart` | `vistas/api_pelicula.dart` |
| `vistas/Caratula.dart` | `vistas/caratula.dart` |
| `vistas/GridAPI.dart` | `vistas/grid_api.dart` |
| `vistas/peliculasVista.dart` | `vistas/peliculas_vista.dart` |

Nota: `pelicula_model.dart` y `movie_model.dart` (antes `peliculasModelo.dart`) parecían duplicados por su nombre similar, pero **no lo eran** — contienen clases distintas (`Peliculas`/`Data` vs `MovieModel`) usadas para llamadas de API distintas, ambas activas.

**Pendiente conocido** (no bloqueante): `test/widget_test.dart` todavía prueba el contador por defecto del template de Flutter y no refleja la app real; probablemente falla si se ejecuta con `flutter test`. Ver más pendientes en los `README.md` de cada subcarpeta de `lib/`.

## Seguridad
Se revisó todo el código en `lib/` buscando API keys, tokens o credenciales hardcodeadas. **No se encontró ninguna**: ambas APIs consumidas son endpoints públicos sin autenticación. No existe archivo `CREDENCIALES_NO_SUBIR.txt` en este proyecto porque no fue necesario.

## Licencia
Uso académico / educativo. Sin licencia formal asignada — *placeholder*, pendiente de definir por el autor (por ejemplo MIT si se desea publicar abiertamente).

## Autor
Danilo Josué Tapia Condorcana — *placeholder*, actualizar con datos de contacto si se publica públicamente.
