import 'package:cinemapedia/infrastructure/datasources/moviedb_datasource.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia/infrastructure/repositories/movie_repository_impl.dart';

// El repositorio se recrea al cambiar el idioma para que TMDB devuelva
// títulos, sinopsis y géneros en el idioma elegido.
final movieRepositoryProvider = Provider((ref) {
  final language = ref.watch(selectedLanguageProvider);
  return MovieRepositoryImpl(MoviedbDatasource(language: language.tmdbCode));
});
