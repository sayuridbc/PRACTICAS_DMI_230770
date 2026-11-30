# 1. Cinemapedia 💜🎬

Cinemapedia es una aplicación Flutter para descubrir películas y consultar
información de TMDB. La práctica integra navegación, consumo de una API, estado
con Riverpod y persistencia local de películas favoritas.

Esta versión estrena un **estilo visual completamente nuevo en tonos rosa y
morado**, un **ícono nuevo**, **filtro por categorías (géneros)** y **cambio de
idioma (Español / English)**.

<p align="center">
  <img src="assets/brand/cinemapedia_icon.png" alt="Ícono de Cinemapedia" width="160" />
</p>

## 2. Funcionalidades

- Catálogo de películas en cartelera, populares, mejor calificadas y próximas.
- Carrusel principal con calificaciones con estrellas y acceso al detalle.
- Búsqueda de películas y consulta de detalles, sinopsis, reparto y
  clasificaciones disponibles por país.
- Favoritos persistidos localmente con Drift.
- **Filtro global por país**: Estados Unidos, México, Alemania y Japón, o vista
  sin filtro de país ("Todos").
- **Filtro por categorías**: la pestaña *Categorías* lista los géneros de TMDB
  (Acción, Comedia, Terror, etc.) y muestra las películas del género elegido
  con paginación. Respeta el país seleccionado y el idioma activo.
- **Cambio de idioma**: Español (`es-MX`) o English (`en-US`) desde el menú
  lateral. Cambia los textos de la interfaz y el contenido que entrega TMDB
  (títulos, sinopsis, géneros y reparto).
- Menú lateral con acceso a Inicio, Categorías, Favoritos y Sección 15, además
  de los selectores de país e idioma.
- Desplazamiento horizontal paginado en las listas; toque para abrir el detalle,
  pulsación larga para alternar favoritos y botón para volver al inicio.
- Manejo de errores de carga, opción para reintentar y límites de tiempo para
  las solicitudes de películas.

La Sección 15 sigue siendo una vista placeholder; no representa una
funcionalidad de catálogo independiente.

## 3. Nuevo estilo visual

| Elemento | Color |
| --- | --- |
| Primario (morado) | `#7B2CBF` |
| Morado profundo (texto de barras y detalles) | `#3B0F78` |
| Secundario (rosa, estrellas, selección) | `#E91E8C` |
| Fondo (rosa suave) | `#FFF0F8` |
| Lila (contenedores y bordes) | `#F3D9FF` |
| Degradado de marca | `#FF6FBE` → `#5B21B6` |

El tema se define en `lib/config/theme/app_theme.dart` (Material 3, esquema de
color propio, barra de navegación, chips, botones, snackbars y barra superior).

### Ícono de la aplicación

El ícono es un carrete de película con un botón de reproducción, sobre un
degradado rosa → morado. Los archivos fuente están en `assets/brand/`
(`cinemapedia_icon.png` y `cinemapedia_icon.svg`) y ya se aplicó a:
Android (`mipmap-*`), iOS (`AppIcon.appiconset`), macOS, Windows
(`app_icon.ico`) y Web (`favicon.png` e `icons/`).

## 4. Arquitectura

La aplicación sigue una arquitectura por capas. Las vistas y widgets consumen
estado de Riverpod; los providers delegan las operaciones a repositorios de
dominio. Los repositorios conectan las interfaces del dominio con los
DataSources de TMDB y Drift. Los modelos de respuesta de TMDB se convierten a
entidades de dominio mediante mappers.

```text
Presentación (Flutter + Riverpod + GoRouter)
        ↓
Dominio (entidades, DataSources y repositorios abstractos)
        ↓
Infraestructura (repositorios, mappers, TMDB y Drift)
```

- **País**: `selectedMovieCountryProvider` se envía a TMDB como `region` y
  `with_origin_country`.
- **Categorías**: `genresProvider` consulta `/genre/movie/list` y
  `moviesByGenreProvider` consulta `/discover/movie` con `with_genres`.
- **Idioma**: `selectedLanguageProvider` define el parámetro `language` de TMDB.
  Al cambiarlo, los repositorios se recrean y el catálogo se vuelve a cargar en
  el idioma elegido. Los textos de la interfaz viven en
  `lib/config/i18n/app_strings.dart`.

## 5. Tecnologías y ejecución

El proyecto utiliza **Flutter y Dart**, Riverpod para el estado, GoRouter para
la navegación, Dio para las solicitudes HTTP, `flutter_dotenv` para cargar la
configuración de TMDB, e Drift/SQLite para los favoritos. Se requiere conexión
a Internet para consultar el catálogo, las búsquedas, los detalles, el reparto
y las imágenes remotas.

### Configuración de la API

La aplicación necesita una API key de TMDB para cargar el contenido. Obtén una
clave de API v3 en [The Movie Database](https://www.themoviedb.org/settings/api)
y crea un archivo `.env` en esta carpeta (`Practica6/cinemapedia`) con:

```env
THE_MOVIEDB_KEY=tu_api_key_v3_de_tmdb
```

El archivo `.env` está declarado como asset de Flutter y se carga al iniciar la
aplicación. Si falta la variable o está vacía, la inicialización de la
configuración falla y las solicitudes no pueden autenticarse. No publiques tu
clave en repositorios ni la compartas: una clave empaquetada como asset puede
extraerse del APK o de otros builds.

### Comandos

Ejecuta los comandos desde la carpeta `Practica6/cinemapedia`:

```text
flutter pub get
flutter analyze
flutter test
flutter run
flutter build apk --release
flutter build web
```

La ruta esperada del APK de release es
`build/app/outputs/flutter-apk/app-release.apk`; confirma que el archivo se haya
generado después de compilar. La versión declarada en `pubspec.yaml` es
`1.0.0+1`.

## 6. Publicación y prueba en línea

No hay un enlace de publicación en Appetize documentado todavía. Cuando se
publique un build, agrega aquí el enlace:

<!-- Pendiente: agregar enlace público de Cinemapedia en Appetize. -->

## 7. Evidencias de la aplicación

> Las imágenes de `docs/capturas/` son **marcadores de posición**. Para poner
> tus capturas reales, toma la captura en tu dispositivo o emulador y
> **reemplaza el archivo con el mismo nombre** (por ejemplo,
> `docs/capturas/02_filtro_paises.png`). No hace falta editar este README.

### 7.1 Ícono de la aplicación

Captura del ícono nuevo en el launcher / pantalla de inicio del dispositivo.

<p align="center">
  <img src="docs/capturas/01_icono.png" alt="Ícono de Cinemapedia en el dispositivo" width="240" />
</p>

### 7.2 Filtrado por países

Menú lateral → *Filtrar por país* (Todos, USA, MÉX, ALEMANIA, JAP) y el
catálogo actualizado según el país elegido.

<p align="center">
  <img src="docs/capturas/02_filtro_paises.png" alt="Filtro por países" width="240" />
</p>

### 7.3 Cambio de idiomas

Menú lateral → *Idioma* (Español / English). Muestra la interfaz y el contenido
de las películas en cada idioma.

<p align="center">
  <img src="docs/capturas/03_cambio_idioma.png" alt="Cambio de idioma" width="240" />
</p>

### 7.4 Filtrado por categorías

Pestaña *Categorías*: chips con los géneros y las películas del género elegido.

<p align="center">
  <img src="docs/capturas/04_categorias.png" alt="Filtro por categorías" width="240" />
</p>

### 7.5 Interfaz general

<table>
  <tr>
    <td align="center">
      Inicio y carrusel<br>
      <img src="docs/capturas/05_inicio.png" alt="Inicio y carrusel" width="240" />
    </td>
    <td align="center">
      Detalle, estrellas y clasificación<br>
      <img src="docs/capturas/06_detalle.png" alt="Detalle de película" width="240" />
    </td>
    <td align="center">
      Favoritos<br>
      <img src="docs/capturas/07_favoritos.png" alt="Favoritos" width="240" />
    </td>
  </tr>
</table>

### 7.6 Validación

<table>
  <tr>
    <td align="center">
      <code>flutter analyze</code><br>
      <img src="docs/capturas/08_flutter_analyze.png" alt="Resultado de flutter analyze" width="360" />
    </td>
    <td align="center">
      <code>flutter test</code><br>
      <img src="docs/capturas/09_flutter_test.png" alt="Resultado de flutter test" width="360" />
    </td>
  </tr>
</table>

## 8. Conclusión

Cinemapedia combina un catálogo consultado desde TMDB, búsqueda y detalle de
películas, filtros por país y por categoría, cambio de idioma, navegación con
GoRouter y favoritos locales con Drift, todo con una identidad visual rosa y
morado. La disponibilidad del catálogo depende de una API key válida y de la
conexión a Internet. La ejecución real en dispositivos, la publicación en
Appetize y las capturas deben verificarse y agregarse por separado; el análisis
estático y las pruebas por sí solos no comprueban esos aspectos.
