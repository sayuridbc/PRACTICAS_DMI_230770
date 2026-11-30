import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:cinemapedia/domain/entities/movie.dart';

import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';

class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
      color: colors.primary,
      fontWeight: FontWeight.bold,
    );
    final strings = ref.watch(stringsProvider);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              IconButton(
                tooltip: strings.openMenu,
                onPressed: () => Scaffold.of(context).openDrawer(),
                icon: const Icon(Icons.menu),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/brand/cinemapedia_icon.png',
                  width: 28,
                  height: 28,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.movie_filter, color: colors.primary),
                ),
              ),
              const SizedBox(width: 8),
              Text(strings.appName, style: titleStyle),
              const Spacer(),
              IconButton(
                onPressed: () {
                  final searchedMovies = ref.read(searchedMoviesProvider);
                  final searchQuery = ref.read(searchQueryProvider);

                  showSearch<Movie?>(
                    query: searchQuery,
                    context: context,
                    delegate: SearchMovieDelegate(
                      initialMovies: searchedMovies,
                      searchLabel: strings.searchHint,
                      searchMovies: (query) => ref
                          .read(searchedMoviesProvider.notifier)
                          .searchMoviesByQuery(
                            query,
                            country: ref.read(selectedMovieCountryProvider),
                          ),
                    ),
                  ).then((movie) {
                    if (movie == null || !context.mounted) return;

                    context.push('/home/0/movie/${movie.id}');
                  });
                },
                icon: const Icon(Icons.search),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
