import 'package:cinemapedia/presentation/widgets/movies/movies_masonry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:cinemapedia/presentation/providers/storage/favorite_movies_provider.dart';

class FavoritesView extends ConsumerStatefulWidget {
  const FavoritesView({super.key});

  @override
  ConsumerState<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends ConsumerState<FavoritesView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(favoriteMoviesProvider.notifier).reload();
    });
  }

  @override
  Widget build(BuildContext context) {
    final favoriteMovies = ref.watch(favoriteMoviesProvider);
    final myMovieList = favoriteMovies.values.toList();

    final colorPrimary = Theme.of(context).colorScheme.secondary;
    final strings = ref.watch(stringsProvider);

    return SafeArea(
      bottom: false,
      child: Column(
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
                  strings.navFavorites,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (myMovieList.isNotEmpty)
                  Text(
                    '${myMovieList.length}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: colorPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                IconButton(
                  tooltip: strings.retry,
                  onPressed: () =>
                      ref.read(favoriteMoviesProvider.notifier).reload(),
                  icon: const Icon(Icons.refresh),
                ),
              ],
            ),
          ),
          Expanded(
            child: myMovieList.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 100,
                          color: colorPrimary,
                        ),
                        const SizedBox(height: 12),
                        Text(strings.noFavorites, textAlign: TextAlign.center),
                      ],
                    ),
                  )
                : MovieMasonry(
                    movies: myMovieList,
                    loadNextPage: () => ref
                        .read(favoriteMoviesProvider.notifier)
                        .loadNextPage(),
                  ),
          ),
        ],
      ),
    );
  }
}
