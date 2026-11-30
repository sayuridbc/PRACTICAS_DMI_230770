import 'package:cinemapedia/domain/entities/app_language.dart';

/// Textos de la interfaz en español e inglés.
class AppStrings {
  final AppLanguage language;

  const AppStrings(this.language);

  String _t(String es, String en) => language.isEnglish ? en : es;

  // General
  String get appName => 'Cinemapedia';
  String get openMenu => _t('Abrir menú', 'Open menu');
  String get searchHint => _t('Buscar películas', 'Search movies');
  String get retry => _t('Reintentar', 'Retry');
  String get backToTop => _t('Volver al principio', 'Back to top');

  // Navegación
  String get navHome => _t('Inicio', 'Home');
  String get navCategories => _t('Categorías', 'Categories');
  String get navFavorites => _t('Favoritos', 'Favorites');
  String get section15 => _t('Sección 15', 'Section 15');

  // Filtros
  String get filterByCountry => _t('Filtrar por país', 'Filter by country');
  String get allCountries => _t('Todos', 'All');
  String get allGenres => _t('Todas', 'All');
  String get languageTitle => _t('Idioma', 'Language');

  // Inicio
  String get nowPlaying => _t('En cines', 'In theaters');
  String get nowPlayingSub => _t('Lunes 20', 'Monday 20');
  String get upcoming => _t('Próximamente', 'Coming soon');
  String get upcomingSub => _t('En este mes', 'This month');
  String get popular => _t('Populares', 'Popular');
  String get topRated => _t('Mejor calificadas', 'Top rated');
  String get topRatedSub => _t('Desde siempre', 'All time');
  String get loadError => _t(
    'No se pudieron cargar las películas. Verifica tu conexión y que THE_MOVIEDB_KEY sea una API key v3 válida de TMDB.',
    'Movies could not be loaded. Check your connection and that THE_MOVIEDB_KEY is a valid TMDB v3 API key.',
  );
  String favoriteUpdated(String title) => _t(
    '$title actualizada en favoritos',
    '$title updated in favorites',
  );

  // Categorías
  String get categoriesTitle => _t('Categorías', 'Categories');
  String get categoriesError => _t(
    'No se pudieron cargar las categorías.',
    'Categories could not be loaded.',
  );
  String get noMoviesInCategory => _t(
    'No hay películas en esta categoría.',
    'There are no movies in this category.',
  );

  // Favoritos
  String get noFavorites =>
      _t('No tienes películas favoritas', 'You have no favorite movies');

  // Sección 15
  String get globalCatalog => _t('Catálogo global', 'Global catalog');
  String cinemaOf(String flag, String country) =>
      _t('$flag Cine de $country', '$flag Cinema of $country');
  String get countryAppliesHint => _t(
    'El país seleccionado se aplica al catálogo desde el menú.',
    'The selected country is applied to the catalog from the menu.',
  );

  // Detalle
  String get movieFallbackTitle => _t('Película', 'Movie');
  String get countryAndRating =>
      _t('País y clasificación', 'Country and rating');
  String get noRating => _t('Sin clasificación', 'No rating');
  String noRatingFor(String country) => _t(
    'No hay clasificación disponible para $country.',
    'No rating available for $country.',
  );
  String get overviewMissing =>
      _t('Sinopsis no disponible.', 'Overview not available.');
  String get cast => _t('Reparto', 'Cast');

  // Carga
  String get pleaseWait => _t('Espere por favor', 'Please wait');
  String get loading => _t('Cargando...', 'Loading...');
  List<String> get loadingMessages => language.isEnglish
      ? const [
          'Loading movies',
          'Buying popcorn',
          'Loading popular titles',
          'Calling my girlfriend',
          'Almost there...',
          'This is taking longer than expected :(',
        ]
      : const [
          'Cargando películas',
          'Comprando palomitas de maíz',
          'Cargando populares',
          'Llamando a mi novia',
          'Ya mero...',
          'Esto está tardando más de lo esperado :(',
        ];
}
