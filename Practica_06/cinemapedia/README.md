# 1. Cinemapedia 💜🎬

https://appetize.io/app/b_gavzfpr2v4q2q3la5enh7cc4qq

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

La versión mínima de Dart está definida en `pubspec.yaml` (`^3.13.2`); usa una
versión compatible de Flutter. En Windows, habilita el **Modo de desarrollador**
en Configuración → Sistema → Para desarrolladores para que Flutter pueda crear
los enlaces simbólicos que necesitan los plugins.

### Configuración de la API

La aplicación necesita una API key de TMDB para cargar el contenido. Obtén una
clave de API v3 en [The Movie Database](https://www.themoviedb.org/settings/api)
y crea un archivo `.env` en `Practica_06\cinemapedia`, al mismo nivel que
`pubspec.yaml`, con:

```env
THE_MOVIEDB_KEY=tu_api_key_v3_de_tmdb
```

El archivo `.env` está declarado como asset de Flutter y se carga al iniciar la
aplicación. Si falta la variable o está vacía, la inicialización de la
configuración falla y las solicitudes no pueden autenticarse. No publiques tu
clave en repositorios ni la compartas: una clave empaquetada como asset puede
extraerse del APK o de otros builds.

### Comandos

Desde PowerShell, ejecuta los comandos desde la raíz del repositorio:

```powershell
Set-Location .\Practica_06\cinemapedia
flutter --version
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

También puedes iniciar la aplicación para Windows con `flutter run -d windows`
o, si tienes un emulador conectado, con `flutter run`. Para generar builds:

```powershell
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

## 7. Capturas de la aplicación

Las imágenes enlazadas aquí son capturas disponibles en el repositorio; las
rutas se indican desde la raíz de `cinemapedia`.

### 7.1 Ícono

<p align="center">
  <img src="assets/brand/cinemapedia_icon.png" alt="Ícono de Cinemapedia" width="180" />
</p>

### 7.2 Filtro por país

El selector permite ver el catálogo con Todos, USA, México, Alemania o Japón.

<p align="center">
  <img src="docs/capturas/paises.png" alt="Selector de países" width="420" />
</p>

<p align="center">
  <img src="docs/capturas/mex.png" alt="Selector de países" width="420" />
</p>

<p align="center">
  <img src="docs/capturas/alemania.png" alt="Selector de países" width="420" />
</p>

<p align="center">
  <img src="docs/capturas/jap.png" alt="Selector de países" width="420" />
</p>

<p align="center">
  <img src="docs/capturas/usa.png" alt="Selector de países" width="420" />
</p>


### 7.3 Interfaz en inglés

Esta captura muestra la interfaz de categorías en inglés.

<p align="center">
  <img src="docs/capturas/idioma.png" alt="Interfaz de Cinemapedia en inglés" width="720" />
</p>

### 7.4 Categorías

<p align="center">
  <img src="docs/capturas/categorias.png" alt="Películas filtradas por categoría" width="560" />
</p>

### 7.5 Inicio y navegación

<table>
  <tr>
    <td align="center">
      Inicio en web<br>
      <img src="docs/capturas/pais.png" alt="Pantalla de inicio en web" width="420" />
    </td>
    <td align="center">
      Interfaz general<br>
      <img src="docs/capturas/interfazGeneral.png" alt="Pantalla principal de Cinemapedia" width="420" />
    </td>
  </tr>
  <tr>
    <td align="center">
      Búsqueda<br>
      <img src="docs/capturas/busqueda.png" alt="Resultados de búsqueda de películas" width="260" />
    </td>
    <td align="center">
      Menú y filtros<br>
      <img src="docs/capturas/panel.png" alt="Menú lateral y filtro por país" width="260" />
    </td>
  </tr>
  <tr>
    <td align="center">
      Detalle de película<br>
      <img src="docs/capturas/detalles.png" alt="Detalle, clasificación y reparto" width="260" />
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

## 9. Descargar APK

[Descargar Cinemapedia APK](build/app/outputs/flutter-apk/app-release.apk)
