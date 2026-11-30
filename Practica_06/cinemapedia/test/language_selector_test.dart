import 'package:cinemapedia/domain/entities/app_language.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:cinemapedia/presentation/widgets/shared/country_filter_selector.dart';
import 'package:cinemapedia/presentation/widgets/shared/language_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('cambiar el idioma actualiza el estado y los textos', (
    tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [LanguageSelector(), CountryFilterSelector()],
            ),
          ),
        ),
      ),
    );

    expect(container.read(selectedLanguageProvider), AppLanguage.es);
    expect(find.text('Todos'), findsOneWidget);
    expect(find.text('MÉX'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pump();

    expect(container.read(selectedLanguageProvider), AppLanguage.en);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('MEX'), findsOneWidget);
    expect(container.read(stringsProvider).navCategories, 'Categories');
  });
}
