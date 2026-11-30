import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:cinemapedia/presentation/widgets/shared/country_filter_selector.dart';
import 'package:cinemapedia/presentation/widgets/shared/language_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CinemapediaDrawer extends ConsumerWidget {
  const CinemapediaDrawer({super.key});

  void _navigate(BuildContext context, String location) {
    Navigator.of(context).pop();
    context.go(location);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final titleSmall = Theme.of(context).textTheme.titleSmall;

    return Drawer(
      backgroundColor: AppTheme.softPink,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              margin: EdgeInsets.zero,
              decoration: const BoxDecoration(gradient: AppTheme.brandGradient),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/brand/cinemapedia_icon.png',
                        width: 56,
                        height: 56,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.movie_filter,
                              size: 48,
                              color: Colors.white,
                            ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      strings.appName,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: Text(strings.navHome),
              onTap: () => _navigate(context, '/home/0'),
            ),
            ListTile(
              leading: const Icon(Icons.category_outlined),
              title: Text(strings.navCategories),
              onTap: () => _navigate(context, '/home/1'),
            ),
            ListTile(
              leading: const Icon(Icons.favorite_outline),
              title: Text(strings.navFavorites),
              onTap: () => _navigate(context, '/home/2'),
            ),
            ListTile(
              leading: const Icon(Icons.movie_filter_outlined),
              title: Text(strings.section15),
              onTap: () => _navigate(context, '/home/3'),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(strings.filterByCountry, style: titleSmall),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: CountryFilterSelector(),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(strings.languageTitle, style: titleSmall),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(12, 0, 12, 16),
              child: LanguageSelector(),
            ),
          ],
        ),
      ),
    );
  }
}
