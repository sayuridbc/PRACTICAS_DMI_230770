import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:cinemapedia/presentation/widgets/movies/favorite_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MoviePosterLink extends ConsumerWidget {
  final Movie movie;
  const MoviePosterLink({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);

    return GestureDetector(
      onTap: () => context.push(
        '/home/0/${movie.isTvShow ? 'tv' : 'movie'}/${movie.id}',
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              movie.posterPath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 280,
                child: Center(child: Icon(Icons.movie_outlined, size: 64)),
              ),
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: FavoriteButton(movie: movie, strings: strings),
          ),
        ],
      ),
    );
  }
}
