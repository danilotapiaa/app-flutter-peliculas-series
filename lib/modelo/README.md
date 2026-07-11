# modelo

## Propósito
Contiene las clases de datos (modelos) que representan la información recibida desde las APIs externas consumidas por la aplicación (Jikan API para anime/series e IMDB no oficial para búsqueda de películas). Estas clases encapsulan el parseo JSON y no contienen lógica de UI ni de red.

## Responsabilidades
- Definir la forma de los datos que la capa de servicio obtiene de las APIs remotas.
- Convertir JSON crudo (`Map<String, dynamic>` / `String`) a objetos Dart tipados (`fromJson`) y viceversa (`toJson`) cuando aplica.
- Proveer valores por defecto seguros (`?? ''`, `?? 0`) para campos que puedan venir nulos desde la API.

## Arquitectura
Cada archivo define una o más clases inmutables (o con campos finales cuando aplica) enfocadas en un recurso remoto concreto. No dependen de Flutter (`material.dart`) ni de la capa de servicio o vistas — son el nivel más bajo de la arquitectura (modelo → servicio → vista).

## Archivos

| Nombre del archivo | Función | Dependencias importantes |
|---|---|---|
| `pelicula_model.dart` | Modela la respuesta de Jikan API para un anime individual (`GET /anime/{id}`). Define `Peliculas` (contenedor) y `Data` (título, imagen, episodios, año, sinopsis). | `dart:convert` |
| `movie_model.dart` (antes `peliculasModelo.dart`) | Modela cada resultado de búsqueda de la API IMDB no oficial (`MovieModel`: título, año, poster, actores). | Ninguna (clase plana) |
| `series_model.dart` | Modela la respuesta de Jikan API para listados de temporada (`GET /seasons/{año}/{temporada}`). Define `SeriesList` y `Series` (título, imagen). | `dart:convert` |

## Flujo de funcionamiento
1. `servicio/pelicula_servicio.dart` llama a la API correspondiente vía `http.get`.
2. La respuesta JSON se decodifica y se pasa al constructor `fromJson` del modelo correspondiente.
3. El objeto resultante se retorna al widget de la vista, que lo consume para renderizar la UI.

## Dependencias
- `dart:convert` (decodificación/codificación JSON) en `pelicula_model.dart` y `series_model.dart`.
- Ninguna dependencia externa en `movie_model.dart`.

## Dependientes
- `lib/servicio/pelicula_servicio.dart` (usa los tres modelos).
- `lib/vistas/api_pelicula.dart` (usa `Peliculas`/`Data` de `pelicula_model.dart`).
- `lib/vistas/grid_api.dart` (usa `Series` de `series_model.dart`).
- `lib/vistas/peliculas_vista.dart` (usa `MovieModel` de `movie_model.dart`).

## Clases y funciones principales
- `Peliculas`, `Data` — modelo de un anime individual (`pelicula_model.dart`).
- `MovieModel` — modelo de resultado de búsqueda de películas (`movie_model.dart`).
- `SeriesList`, `Series` — modelo de listado de series por temporada (`series_model.dart`).

## Patrones utilizados
- **Factory constructor** (`fromJson`) para deserialización JSON, patrón estándar en Dart/Flutter.
- Separación de responsabilidades: el modelo solo conoce la forma de los datos, no cómo se obtienen (eso es responsabilidad de `servicio/`).

## Posibles mejoras
- Unificar el manejo de nulos (algunos modelos usan `?? ''`/`?? 0`, otros no validan) con un enfoque consistente, por ejemplo usando `json_serializable`.
- Los tres modelos representan conceptos parecidos (anime/serie/película) con campos parcialmente solapados; se podría evaluar una interfaz común (`MediaItem`) si el proyecto crece.
- Renombrar clases para reflejar mejor el dominio real (los datos son de anime vía Jikan, no "películas" strictamente), aunque esto excede el alcance de esta limpieza de nombres de archivo/carpeta.

## Notas técnicas
- `peliculasModelo.dart` fue renombrado a `movie_model.dart` (snake_case, nombre de archivo alineado al nombre de la clase `MovieModel`) como parte de la unificación de convención de nombres del proyecto. No se modificó su contenido/lógica.
- No existían modelos duplicados entre `pelicula_model.dart` y (el antiguo) `peliculasModelo.dart`: son clases distintas (`Peliculas`/`Data` vs `MovieModel`) usadas para APIs distintas; ambos archivos estaban en uso activo.
