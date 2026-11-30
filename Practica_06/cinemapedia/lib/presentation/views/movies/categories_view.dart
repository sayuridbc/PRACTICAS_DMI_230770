import 'dart:async';

import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/movies/movies_masonry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Filtro por categorías (géneros de TMDB). Respeta el país seleccionado
/// en el menú y el idioma activo.
class CategoriesView extends ConsumerWidget {
  const CategoriesView({super.key});

  static const _genreEmojis = <int, String>{
    28: '💥',
    12: '🧭',
    16: '🎨',
    35: '😂',
    80: '🕵️',
    99: '🎥',
    18: '🎭',
    10751: '👨‍👩‍👧',
    14: '🧚',
    36: '📜',
    27: '👻',
    10402: '🎵',
    9648: '🔍',
    10749: '💖',
    878: '🚀',
    10770: '📺',
    53: '😱',
    10752: '⚔️',
    37: '🤠',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final genresAsync = ref.watch(genresProvider);
    final selectedGenreId = ref.watch(selectedGenreIdProvider);
    final country = ref.watch(selectedMovieCountryProvider);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                IconButton(
                  tooltip: strings.openMenu,
                  onPressed: () => Scaffold.of(context).openDrawer(),
                  icon: const Icon(Icons.menu),
                ),
                Text(
                  strings.categoriesTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          genresAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
            error: (error, stackTrace) => Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(child: Text(strings.categoriesError)),
                  FilledButton(
                    onPressed: () => ref.invalidate(genresProvider),
                    child: Text(strings.retry),
                  ),
                ],
              ),
            ),
            data: (genres) => _GenreChips(
              genres: genres,
              selectedGenreId: selectedGenreId,
              allLabel: strings.allGenres,
              emojis: _genreEmojis,
              onSelected: (id) =>
                  ref.read(selectedGenreIdProvider.notifier).state = id,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _GenreMovies(
              query: GenreQuery(genreId: selectedGenreId, country: country),
            ),
          ),
        ],
      ),
    );
  }
}

class _GenreChips extends StatelessWidget {
  final List<Genre> genres;
  final int? selectedGenreId;
  final String allLabel;
  final Map<int, String> emojis;
  final ValueChanged<int?> onSelected;

  const _GenreChips({
    required this.genres,
    required this.selectedGenreId,
    required this.allLabel,
    required this.emojis,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              avatar: const Text('✨'),
              label: Text(allLabel),
              selected: selectedGenreId == null,
              onSelected: (_) => onSelected(null),
            ),
          ),
          for (final genre in genres)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                avatar: Text(emojis[genre.id] ?? '🎬'),
                label: Text(genre.name),
                selected: selectedGenreId == genre.id,
                onSelected: (_) => onSelected(genre.id),
              ),
            ),
        ],
      ),
    );
  }
}

class _GenreMovies extends ConsumerWidget {
  final GenreQuery query;

  const _GenreMovies({required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final state = ref.watch(moviesByGenreProvider(query));
    final notifier = ref.read(moviesByGenreProvider(query).notifier);

    // Primera página: se pide una sola vez por combinación género + país.
    if (state.movies.isEmpty &&
        !state.isLoading &&
        state.error == null &&
        notifier.currentPage == 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) unawaited(notifier.loadNextPage());
      });
    }

    if (state.movies.isEmpty && state.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(strings.categoriesError, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => notifier.loadNextPage(),
                child: Text(strings.retry),
              ),
            ],
          ),
        ),
      );
    }

    if (state.movies.isEmpty) {
      if (state.isLoading || notifier.currentPage == 0) {
        return const Center(child: CircularProgressIndicator(strokeWidth: 2));
      }
      return Center(child: Text(strings.noMoviesInCategory));
    }

    return MovieMasonry(
      key: ValueKey('genre-${query.genreId}-${query.country?.code}'),
      movies: state.movies,
      loadNextPage: () async {
        final before = ref.read(moviesByGenreProvider(query)).movies.length;
        await notifier.loadNextPage();
        final after = ref.read(moviesByGenreProvider(query)).movies;
        return List<Movie>.from(after.skip(before));
      },
    );
  }
}
