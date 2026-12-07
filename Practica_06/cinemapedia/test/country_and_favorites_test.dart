import 'package:cinemapedia/domain/entities/app_language.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/entities/movie_country.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:cinemapedia/presentation/widgets/shared/country_filter_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('TV favorites use a separate key from movies', () {
    final movie = _movie(42);
    final show = _movie(42, isTvShow: true);

    expect(movie.favoriteId, 42);
    expect(show.favoriteId, -42);
  });

  test('countries select their native interface language', () {
    expect(MovieCountry.usa.language, AppLanguage.en);
    expect(MovieCountry.mexico.language, AppLanguage.es);
    expect(MovieCountry.germany.language, AppLanguage.de);
    expect(MovieCountry.japan.language, AppLanguage.ja);
  });

  testWidgets('selecting Japan updates the interface language', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: Consumer(
              builder: (context, ref, _) => Column(
                children: [
                  const CountryFilterSelector(),
                  Text(ref.watch(stringsProvider).navFavorites),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('JAP'));
    await tester.pumpAndSettle();

    expect(find.text('お気に入り'), findsOneWidget);
  });
}

Movie _movie(int id, {bool isTvShow = false}) => Movie(
  adult: false,
  backdropPath: '',
  genreIds: const [],
  id: id,
  originalLanguage: 'en',
  originalTitle: 'Title',
  overview: '',
  popularity: 0,
  posterPath: '',
  releaseDate: DateTime(2026),
  title: 'Title',
  video: false,
  voteAverage: 0,
  voteCount: 0,
  isTvShow: isTvShow,
);
