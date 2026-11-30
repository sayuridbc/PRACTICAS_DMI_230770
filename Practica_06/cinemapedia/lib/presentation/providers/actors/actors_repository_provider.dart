import 'package:cinemapedia/infrastructure/datasources/actor_moviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/actor_repository_impl.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// El repositorio se recrea al cambiar el idioma.
final actorsRepositoryProvider = Provider((ref) {
  final language = ref.watch(selectedLanguageProvider);
  return ActorRepositoryImpl(ActorMovieDbDatasource(language: language.tmdbCode));
});
