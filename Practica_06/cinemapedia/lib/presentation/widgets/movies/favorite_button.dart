import 'package:cinemapedia/config/i18n/app_strings.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/storage/favorite_movies_provider.dart';
import 'package:cinemapedia/presentation/providers/storage/is_favorite_movie_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoriteButton extends ConsumerWidget {
  final Movie movie;
  final AppStrings strings;

  const FavoriteButton({super.key, required this.movie, required this.strings});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteAsync = ref.watch(isFavoriteMovieProvider(movie.favoriteId));
    final isFavorite = favoriteAsync.asData?.value ?? false;

    return IconButton(
      tooltip: isFavorite
          ? strings.removeFromFavorites
          : strings.addToFavorites,
      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
      onPressed: favoriteAsync.isLoading
          ? null
          : () async {
              await ref
                  .read(favoriteMoviesProvider.notifier)
                  .toggleFavoriteMovie(movie);
              ref.invalidate(isFavoriteMovieProvider(movie.favoriteId));
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(strings.favoriteUpdated(movie.title)),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
    );
  }
}
