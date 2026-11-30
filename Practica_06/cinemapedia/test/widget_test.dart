import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/movie_country.dart';
import 'package:cinemapedia/presentation/providers/movies/genres_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:cinemapedia/presentation/screens/movies/home_screen.dart';

void main() {
  testWidgets('la pantalla de categorías muestra los géneros y la navegación', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          genresProvider.overrideWith(
            (ref) async => const [
              Genre(id: 28, name: 'Acción'),
              Genre(id: 35, name: 'Comedia'),
            ],
          ),
          moviesByGenreProvider.overrideWith(
            (ref, query) => MoviesNotifier(
              fetchMoreMovies: ({int page = 1, MovieCountry? country}) async =>
                  [],
            ),
          ),
        ],
        child: const MaterialApp(home: HomeScreen(pageIndex: 1)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Todas'), findsOneWidget);
    expect(find.text('Acción'), findsOneWidget);
    expect(find.text('Comedia'), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
  });
}
