# vistas

## Propósito
Contiene los widgets de pantalla (UI) de la aplicación: cada archivo representa una vista completa que se muestra dentro de la navegación inferior (`BottomNavigationBar`) definida en `main.dart`.

## Responsabilidades
- Renderizar la interfaz visible para el usuario (listas, grillas, formularios de búsqueda, reproductor de video).
- Solicitar datos a la capa de servicio (`servicio/pelicula_servicio.dart`) y mantener el estado local de carga (`_lista`, `loading`, etc.).
- Manejar interacción del usuario (búsqueda, taps) y mostrar estados de carga/vacío/error.

## Arquitectura
Todos los widgets son `StatefulWidget` (excepto que ninguno lo requiera de otro modo) que en su `initState()` disparan la carga de datos desde `servicio/` y usan `setState()` para refrescar la UI cuando llegan los resultados. No hay gestión de estado global (Provider/Bloc/Riverpod): cada vista gestiona su propio estado de forma aislada.

## Archivos

| Nombre del archivo | Función | Dependencias importantes |
|---|---|---|
| `caratula.dart` (antes `Caratula.dart`) | Vista de portada/carátula estática con datos del estudiante (nombre, nivel) y logo institucional. Sin llamadas a red. | `package:flutter/material.dart` |
| `api_pelicula.dart` (antes `APIPelicula.dart`) | Vista que carga y muestra el detalle de un anime individual (`Peliculas`/`Data`) junto con un reproductor de YouTube embebido. | `pelicula_model.dart`, `pelicula_servicio.dart`, `package:youtube_player_flutter` |
| `grid_api.dart` (antes `GridAPI.dart`) | Vista en cuadrícula (`GridView.count`) que muestra el listado de series de una temporada. | `series_model.dart`, `pelicula_servicio.dart` |
| `peliculas_vista.dart` (antes `peliculasVista.dart`) | Vista `MovieSearchView`: buscador de películas por texto libre contra la API IMDB no oficial, con lista de resultados. | `movie_model.dart`, `pelicula_servicio.dart` |

## Flujo de funcionamiento
1. `main.dart` monta las 4 vistas dentro de una lista (`_content2`) y alterna cuál se muestra según el índice seleccionado en el `BottomNavigationBar`.
2. Al montarse, `api_pelicula.dart` y `grid_api.dart` disparan automáticamente su carga de datos en `initState()`.
3. `peliculas_vista.dart` carga datos solo cuando el usuario dispara una búsqueda (botón o `onSubmitted`).
4. Cada vista muestra un indicador de carga mientras `_lista`/`loading` está en su estado inicial, y luego renderiza los resultados o un mensaje de "vacío".

## Dependencias
- `package:flutter/material.dart` (todas).
- `package:youtube_player_flutter` (`api_pelicula.dart`).
- `lib/modelo/` (modelos de datos) y `lib/servicio/pelicula_servicio.dart` (obtención de datos), excepto `caratula.dart` que no tiene dependencias de datos.

## Dependientes
- `lib/main.dart` importa y muestra las cuatro vistas.

## Clases y funciones principales
- `Caratula` / `_CaratulaState` — portada estática.
- `APIPelicula` / `_APIPeliculaState` — detalle de anime + reproductor de video.
- `GridAPI` / `_GridAPIState` — grilla de series.
- `MovieSearchView` / `_MovieSearchViewState` — buscador de películas.

## Patrones utilizados
- Widget con estado (`StatefulWidget`) + `setState()` para refrescar tras operaciones asíncronas.
- Carga diferida (`initState` → `async` loader) para llamadas de red.
- Manejo básico de estados de UI: cargando / vacío / con datos.

## Posibles mejoras
- Extraer estados de "cargando"/"vacío"/"error" a un widget reutilizable, ya que el patrón se repite en las tres vistas con datos.
- Mover la construcción de tarjetas/ítems a widgets separados para mejorar la legibilidad de los `build()`.
- Migrar a una gestión de estado más robusta (Provider/Riverpod) si la app crece más allá de 4 vistas.
- Corregir las etiquetas duplicadas "Serie"/"Series" en el `BottomNavigationBar` de `main.dart` (fuera del alcance de esta limpieza de nombres).

## Notas técnicas
- Todos los nombres de archivo de esta carpeta se renombraron de `PascalCase`/`camelCase` (`APIPelicula.dart`, `Caratula.dart`, `GridAPI.dart`, `peliculasVista.dart`) a `snake_case` (`api_pelicula.dart`, `caratula.dart`, `grid_api.dart`, `peliculas_vista.dart`) para seguir la convención estándar de nombres de archivo en Dart. Los nombres de las clases (`APIPelicula`, `Caratula`, `GridAPI`, `MovieSearchView`) no se modificaron.
- Todos los imports en `lib/main.dart` y en los propios archivos de esta carpeta se actualizaron para apuntar a las nuevas rutas; se verificó con grep en todo el proyecto que no quedaran referencias a los nombres de archivo antiguos.
