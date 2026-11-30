import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/movie_country.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Lista de géneros de TMDB en el idioma activo.
final genresProvider = FutureProvider<List<Genre>>((ref) {
  return ref.watch(movieRepositoryProvider).getGenres();
});

/// Género seleccionado en la pantalla Categorías (`null` = todas).
final selectedGenreIdProvider = StateProvider<int?>((ref) => null);

/// Clave de la familia: género + país seleccionados.
class GenreQuery {
  final int? genreId;
  final MovieCountry? country;

  const GenreQuery({this.genreId, this.country});

  @override
  bool operator ==(Object other) =>
      other is GenreQuery &&
      other.genreId == genreId &&
      other.country == country;

  @override
  int get hashCode => Object.hash(genreId, country);
}

/// Películas paginadas por categoría (respeta el filtro por país).
final moviesByGenreProvider =
    StateNotifierProvider.family<MoviesNotifier, MoviesState, GenreQuery>((
      ref,
      query,
    ) {
      final repository = ref.watch(movieRepositoryProvider);
      return MoviesNotifier(
        country: query.country,
        fetchMoreMovies: ({int page = 1, MovieCountry? country}) =>
            repository.getMoviesByGenre(
              genreId: query.genreId,
              page: page,
              country: country,
            ),
      );
    });
