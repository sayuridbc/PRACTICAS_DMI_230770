import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/entities/movie_country.dart';
import 'package:cinemapedia/domain/repositories/movies_repository.dart';

class MovieRepositoryImpl extends MoviesRepository {
  final MoviesDatasource datasource;
  MovieRepositoryImpl(this.datasource);

  @override
  Future<List<Movie>> getNowPlaying({int page = 1, MovieCountry? country}) {
    return datasource.getNowPlaying(page: page, country: country);
  }

  @override
  Future<List<Movie>> getPopular({int page = 1, MovieCountry? country}) {
    return datasource.getPopular(page: page, country: country);
  }

  @override
  Future<List<Movie>> getPopularTv({int page = 1, MovieCountry? country}) {
    return datasource.getPopularTv(page: page, country: country);
  }

  @override
  Future<List<Movie>> getUpcoming({int page = 1, MovieCountry? country}) {
    return datasource.getUpcoming(page: page, country: country);
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1, MovieCountry? country}) {
    return datasource.getTopRated(page: page, country: country);
  }

  @override
  Future<List<Genre>> getGenres() {
    return datasource.getGenres();
  }

  @override
  Future<List<Movie>> getMoviesByGenre({
    int? genreId,
    int page = 1,
    MovieCountry? country,
  }) {
    return datasource.getMoviesByGenre(
      genreId: genreId,
      page: page,
      country: country,
    );
  }

  @override
  Future<Movie> getMovieById(String movieId, {bool isTvShow = false}) {
    return datasource.getMovieById(movieId, isTvShow: isTvShow);
  }

  @override
  Future<List<Movie>> searchMovies(String query, {MovieCountry? country}) {
    return datasource.searchMovies(query, country: country);
  }
}
