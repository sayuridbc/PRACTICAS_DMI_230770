import 'package:cinemapedia/domain/entities/app_language.dart';

/// Textos de la interfaz en los idiomas soportados.
class AppStrings {
  final AppLanguage language;

  const AppStrings(this.language);

  String _t(String es, String en, String de, String ja) => switch (language) {
    AppLanguage.es => es,
    AppLanguage.en => en,
    AppLanguage.de => de,
    AppLanguage.ja => ja,
  };

  // General
  String get appName => 'Cinemapedia';
  String get openMenu =>
      _t('Abrir menú', 'Open menu', 'Menü öffnen', 'メニューを開く');
  String get searchHint =>
      _t('Buscar películas', 'Search movies', 'Filme suchen', '映画を検索');
  String get retry => _t('Reintentar', 'Retry', 'Erneut versuchen', '再試行');
  String get backToTop =>
      _t('Volver al principio', 'Back to top', 'Zurück nach oben', 'ページの先頭へ');

  // Navegación
  String get navHome => _t('Inicio', 'Home', 'Startseite', 'ホーム');
  String get navCategories =>
      _t('Categorías', 'Categories', 'Kategorien', 'カテゴリー');
  String get navFavorites => _t('Favoritos', 'Favorites', 'Favoriten', 'お気に入り');
  String get section15 =>
      _t('Sección 15', 'Section 15', 'Abschnitt 15', 'セクション15');

  // Filtros
  String get filterByCountry => _t(
    'Filtrar por país',
    'Filter by country',
    'Nach Land filtern',
    '国で絞り込む',
  );
  String get allCountries => _t('Todos', 'All', 'Alle', 'すべて');
  String get allGenres => _t('Todas', 'All', 'Alle', 'すべて');
  String get languageTitle => _t('Idioma', 'Language', 'Sprache', '言語');

  // Inicio
  String get nowPlaying => _t('En cines', 'In theaters', 'Im Kino', '上映中');
  String get nowPlayingSub =>
      _t('Lunes 20', 'Monday 20', 'Montag 20', '20日（月）');
  String get upcoming => _t('Próximamente', 'Coming soon', 'Demnächst', '近日公開');
  String get upcomingSub =>
      _t('En este mes', 'This month', 'Diesen Monat', '今月');
  String get popular => _t('Populares', 'Popular', 'Beliebt', '人気の映画');
  String get popularSeries =>
      _t('Series populares', 'Popular TV shows', 'Beliebte Serien', '人気のテレビ番組');
  String get topRated =>
      _t('Mejor calificadas', 'Top rated', 'Bestbewertet', '高評価');
  String get topRatedSub => _t('Desde siempre', 'All time', 'Allzeit', '歴代');
  String get loadError => _t(
    'No se pudo cargar el contenido. Verifica tu conexión y que THE_MOVIEDB_KEY sea una API key v3 válida de TMDB.',
    'Content could not be loaded. Check your connection and that THE_MOVIEDB_KEY is a valid TMDB v3 API key.',
    'Inhalte konnten nicht geladen werden. Prüfe deine Verbindung und ob THE_MOVIEDB_KEY ein gültiger TMDB-v3-API-Schlüssel ist.',
    'コンテンツを読み込めませんでした。接続と、THE_MOVIEDB_KEY が有効な TMDB v3 API キーであることを確認してください。',
  );
  String favoriteUpdated(String title) => _t(
    'Favoritos actualizados: $title',
    '$title updated in favorites',
    '$title wurde in den Favoriten aktualisiert',
    '$title をお気に入りに更新しました',
  );
  String get addToFavorites => _t(
    'Agregar a favoritos',
    'Add to favorites',
    'Zu Favoriten hinzufügen',
    'お気に入りに追加',
  );
  String get removeFromFavorites => _t(
    'Quitar de favoritos',
    'Remove from favorites',
    'Aus Favoriten entfernen',
    'お気に入りから削除',
  );

  // Categorías
  String get categoriesTitle =>
      _t('Categorías', 'Categories', 'Kategorien', 'カテゴリー');
  String get categoriesError => _t(
    'No se pudieron cargar las categorías.',
    'Categories could not be loaded.',
    'Kategorien konnten nicht geladen werden.',
    'カテゴリーを読み込めませんでした。',
  );
  String get noMoviesInCategory => _t(
    'No hay películas en esta categoría.',
    'There are no movies in this category.',
    'In dieser Kategorie gibt es keine Filme.',
    'このカテゴリーに映画はありません。',
  );

  // Favoritos
  String get noFavorites => _t(
    'Todavía no tienes favoritos',
    'You have no favorites yet',
    'Du hast noch keine Favoriten',
    'お気に入りはまだありません',
  );

  // Sección 15
  String get globalCatalog =>
      _t('Catálogo global', 'Global catalog', 'Globaler Katalog', '世界のカタログ');
  String cinemaOf(String flag, String country) => _t(
    '$flag Cine de $country',
    '$flag Cinema of $country',
    '$flag Kino aus $country',
    '$flag $countryの映画',
  );
  String get countryAppliesHint => _t(
    'El país seleccionado se aplica al catálogo desde el menú.',
    'The selected country is applied to the catalog from the menu.',
    'Das ausgewählte Land wird über das Menü auf den Katalog angewendet.',
    '選択した国のカタログはメニューから適用されます。',
  );

  // Detalle
  String get movieFallbackTitle => _t('Película', 'Movie', 'Film', '映画');
  String get tvFallbackTitle => _t('Serie', 'TV show', 'Fernsehserie', 'テレビ番組');
  String get countryAndRating => _t(
    'País y clasificación',
    'Country and rating',
    'Land und Altersfreigabe',
    '国とレーティング',
  );
  String get noRating =>
      _t('Sin clasificación', 'No rating', 'Keine Altersfreigabe', 'レーティングなし');
  String noRatingFor(String country) => _t(
    'No hay clasificación disponible para $country.',
    'No rating available for $country.',
    'Keine Altersfreigabe für $country verfügbar.',
    '$countryのレーティング情報はありません。',
  );
  String get overviewMissing => _t(
    'Sinopsis no disponible.',
    'Overview not available.',
    'Keine Beschreibung verfügbar.',
    'あらすじはありません。',
  );
  String get cast => _t('Reparto', 'Cast', 'Besetzung', 'キャスト');

  // Carga
  String get pleaseWait =>
      _t('Espere por favor', 'Please wait', 'Bitte warten', 'お待ちください');
  String get loading =>
      _t('Cargando...', 'Loading...', 'Wird geladen...', '読み込み中...');
  List<String> get loadingMessages => switch (language) {
    AppLanguage.es => const [
      'Cargando películas y series',
      'Comprando palomitas de maíz',
      'Cargando populares',
      'Llamando a mi novia',
      'Ya mero...',
      'Esto está tardando más de lo esperado :(',
    ],
    AppLanguage.en => const [
      'Loading movies and TV shows',
      'Buying popcorn',
      'Loading popular titles',
      'Calling my girlfriend',
      'Almost there...',
      'This is taking longer than expected :(',
    ],
    AppLanguage.de => const [
      'Filme und Serien werden geladen',
      'Popcorn wird gekauft',
      'Beliebte Titel werden geladen',
      'Meine Freundin wird angerufen',
      'Fast geschafft...',
      'Das dauert länger als erwartet :(',
    ],
    AppLanguage.ja => const [
      '映画とシリーズを読み込み中',
      'ポップコーンを買っています',
      '人気作品を読み込み中',
      '彼女に電話しています',
      'もうすぐです...',
      '予想より時間がかかっています :(',
    ],
  };
}
