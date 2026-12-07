import 'package:cinemapedia/domain/entities/movie_country.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:cinemapedia/presentation/providers/filters/movie_country_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CountryFilterSelector extends ConsumerWidget {
  const CountryFilterSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCountry = ref.watch(selectedMovieCountryProvider);
    final language = ref.watch(selectedLanguageProvider);
    final strings = ref.watch(stringsProvider);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        FilterChip(
          avatar: const Text('🌍'),
          label: Text(strings.allCountries),
          selected: selectedCountry == null,
          onSelected: (_) {
            ref.read(selectedMovieCountryProvider.notifier).state = null;
          },
        ),
        for (final country in MovieCountry.supported)
          FilterChip(
            avatar: Text(country.flag),
            label: Text(country.shortNameFor(language)),
            tooltip: country.nameFor(language),
            selected: selectedCountry == country,
            onSelected: (_) {
              ref.read(selectedMovieCountryProvider.notifier).state = country;
              ref.read(selectedLanguageProvider.notifier).state =
                  country.language;
            },
          ),
      ],
    );
  }
}
