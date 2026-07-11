# servicio

## Propósito
Contiene la capa de acceso a datos (networking) de la aplicación: realiza las peticiones HTTP a las APIs externas y transforma las respuestas en instancias de los modelos definidos en `lib/modelo/`.

## Responsabilidades
- Construir las URLs de las APIs consumidas (Jikan API y la API IMDB no oficial).
- Ejecutar las peticiones HTTP (`http.get`) y manejar códigos de estado y errores/excepciones.
- Decodificar el JSON de respuesta y delegar el parseo a los modelos (`Peliculas.fromJson`, `Series.fromJson`, `MovieModel.fromJson`).
- Registrar errores mediante `dart:developer` (`developer.log`).

## Arquitectura
Un único archivo (`pelicula_servicio.dart`) concentra toda la lógica de red de la app en una clase de servicio (`PeliculaService`) con métodos de instancia y un método estático. Es consumido directamente por los widgets de `lib/vistas/`, sin una capa intermedia de repositorio o inyección de dependencias.

## Archivos

| Nombre del archivo | Función | Dependencias importantes |
|---|---|---|
| `pelicula_servicio.dart` | Define `PeliculaService` con: `getPeliculas()` (anime individual desde Jikan), `getSeriesLista()` (listado de series por temporada desde Jikan) y `searchMovies()` estático (búsqueda de películas en la API IMDB no oficial). | `package:http`, `dart:convert`, `dart:developer`, `../modelo/pelicula_model.dart`, `../modelo/series_model.dart`, `../modelo/movie_model.dart` |

## Flujo de funcionamiento
1. La vista instancia `PeliculaService()` (o llama al método estático `searchMovies`).
2. El servicio arma la URL con `Uri.https`/`Uri.parse` y ejecuta `http.get`.
3. Si la respuesta es `200`, decodifica el JSON y lo mapea a los modelos correspondientes; si falla, registra el error con `developer.log` y retorna `null`/lista vacía según el caso.
4. La vista recibe la lista de objetos y actualiza su estado (`setState`) para renderizar.

## Dependencias
- `package:http` para las peticiones HTTP.
- `dart:convert` para decodificar JSON.
- `dart:developer` para logging de errores.
- `lib/modelo/pelicula_model.dart`, `lib/modelo/series_model.dart`, `lib/modelo/movie_model.dart`.

## Dependientes
- `lib/vistas/api_pelicula.dart` (usa `getPeliculas()`).
- `lib/vistas/grid_api.dart` (usa `getSeriesLista()`).
- `lib/vistas/peliculas_vista.dart` (usa `PeliculaService.searchMovies()`).

## Clases y funciones principales
- `PeliculaService.getPeliculas()` — obtiene los datos de un anime individual desde Jikan.
- `PeliculaService.getSeriesLista()` — obtiene el listado de series de una temporada desde Jikan.
- `PeliculaService.searchMovies(String query)` (estático) — busca películas por texto en la API IMDB no oficial.

## Patrones utilizados
- **Service layer**: aísla el acceso a red del resto de la app.
- Manejo de errores con `try/catch` y logging centralizado vía `developer.log`.

## Posibles mejoras
- Extraer las URLs base (`api.jikan.moe`, `imdb.iamidiotareyoutoo.com`) a constantes de configuración compartidas.
- Sustituir los `print()` dentro de `searchMovies` por `developer.log` para consistencia con el resto de la clase.
- Considerar dividir `PeliculaService` en servicios más pequeños por dominio (anime, series, búsqueda de películas) si la app crece.
- Añadir manejo de timeouts y reintentos.

## Notas técnicas
- Se eliminó `MyHttpOverrides.dart`: definía una clase (`MyHttpOverrides extends HttpOverrides`) para omitir la validación de certificados SSL, pero no estaba referenciada en ningún punto de la app (nunca se asignaba a `HttpOverrides.global`). Se verificó con grep en todo el proyecto que no tenía ningún uso antes de borrarla.
- Se eliminó `peliculasServicios.dart`: definía `MovieApiService.searchMovies()`, una copia exacta de la lógica ya presente y en uso dentro de `PeliculaService.searchMovies()` (en `pelicula_servicio.dart`). Se verificó con grep que `MovieApiService` no era importado ni referenciado desde ningún archivo del proyecto (era código muerto/duplicado obsoleto), por lo que se eliminó con seguridad.
