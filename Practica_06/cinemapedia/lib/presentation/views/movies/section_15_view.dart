import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:cinemapedia/presentation/providers/filters/movie_country_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Section15View extends ConsumerWidget {
  const Section15View({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final country = ref.watch(selectedMovieCountryProvider);
    final colors = Theme.of(context).colorScheme;
    final strings = ref.watch(stringsProvider);
    final language = ref.watch(selectedLanguageProvider);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text(strings.section15),
          leading: Builder(
            builder: (context) => IconButton(
              tooltip: strings.openMenu,
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Icons.menu),
            ),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.movie_filter_outlined,
                    size: 72,
                    color: colors.secondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    strings.section15,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    country == null
                        ? strings.globalCatalog
                        : strings.cinemaOf(
                            country.flag,
                            country.nameFor(language),
                          ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    strings.countryAppliesHint,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
