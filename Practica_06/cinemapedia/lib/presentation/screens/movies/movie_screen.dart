import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/entities/movie_country.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_by_movie_provider.dart';
import 'package:cinemapedia/config/i18n/app_strings.dart';
import 'package:cinemapedia/domain/entities/app_language.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:cinemapedia/presentation/providers/filters/movie_country_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_info_provider.dart';
import 'package:cinemapedia/presentation/widgets/movies/favorite_button.dart';
import 'package:cinemapedia/presentation/widgets/shared/rating_stars.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovieScreen extends ConsumerStatefulWidget {
  static const name = 'movie-screen';

  final String movieId;
  final bool isTvShow;

  const MovieScreen({super.key, required this.movieId, this.isTvShow = false});

  @override
  ConsumerState<MovieScreen> createState() => _MovieScreenState();
}

class _MovieScreenState extends ConsumerState<MovieScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref
          .read(movieInfoProvider.notifier)
          .loadMovie(widget.movieId, isTvShow: widget.isTvShow);
      ref
          .read(actorsByMovieProvider.notifier)
          .loadActors(widget.movieId, isTvShow: widget.isTvShow);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaKey = '${widget.isTvShow ? 'tv' : 'movie'}:${widget.movieId}';
    final movie = ref.watch(movieInfoProvider)[mediaKey];
    final actors = ref.watch(actorsByMovieProvider)[mediaKey] ?? [];
    final selectedCountry = ref.watch(selectedMovieCountryProvider);
    final strings = ref.watch(stringsProvider);
    final language = ref.watch(selectedLanguageProvider);
    ref.listen(selectedLanguageProvider, (previous, next) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref
            .read(movieInfoProvider.notifier)
            .loadMovie(widget.movieId, isTvShow: widget.isTvShow);
        ref
            .read(actorsByMovieProvider.notifier)
            .loadActors(widget.movieId, isTvShow: widget.isTvShow);
      });
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          movie?.title ??
              (widget.isTvShow
                  ? strings.tvFallbackTitle
                  : strings.movieFallbackTitle),
        ),
        actions: [
          if (movie != null) FavoriteButton(movie: movie, strings: strings),
        ],
      ),
      body: movie == null
          ? const Center(child: CircularProgressIndicator())
          : _MovieDetails(
              movie: movie,
              actors: actors,
              selectedCountryCode: selectedCountry?.code,
              strings: strings,
              language: language,
            ),
    );
  }
}

class _MovieDetails extends StatelessWidget {
  final Movie movie;
  final List<Actor> actors;
  final String? selectedCountryCode;
  final AppStrings strings;
  final AppLanguage language;

  const _MovieDetails({
    required this.movie,
    required this.actors,
    required this.selectedCountryCode,
    required this.strings,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            movie.backdropPath,
            width: double.infinity,
            height: 240,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              height: 240,
              child: Center(child: Icon(Icons.movie_outlined, size: 64)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(movie.title, style: textTheme.headlineSmall),
                const SizedBox(height: 8),
                RatingStars(rating: movie.voteAverage),
                const SizedBox(height: 16),
                if (!movie.isTvShow &&
                    movie.productionCountries.isNotEmpty) ...[
                  Text(strings.countryAndRating, style: textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final country in movie.productionCountries)
                        Chip(
                          avatar: Text(MovieCountry.flagForCode(country.code)),
                          label: Text(
                            '${country.name}: '
                            '${movie.countryCertifications[country.code]?.isNotEmpty == true ? movie.countryCertifications[country.code] : strings.noRating}',
                          ),
                        ),
                    ],
                  ),
                  if (selectedCountryCode != null &&
                      !movie.productionCountries.any(
                        (country) => country.code == selectedCountryCode,
                      ))
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        strings.noRatingFor(_countryName(selectedCountryCode!)),
                      ),
                    ),
                  const SizedBox(height: 16),
                ],
                Text(
                  movie.overview.isEmpty
                      ? strings.overviewMissing
                      : movie.overview,
                ),
                if (actors.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text(strings.cast, style: textTheme.titleLarge),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 150,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: actors.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final actor = actors[index];
                        return SizedBox(
                          width: 90,
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(45),
                                child: Image.network(
                                  actor.profilePath,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const SizedBox(
                                        width: 80,
                                        height: 80,
                                        child: Icon(Icons.person, size: 48),
                                      ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                actor.name,
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _countryName(String code) {
    for (final country in MovieCountry.supported) {
      if (country.code == code) return country.nameFor(language);
    }
    return code;
  }
}
