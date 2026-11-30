import 'package:cinemapedia/domain/entities/app_language.dart';
import 'package:cinemapedia/presentation/providers/filters/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Selector de idioma (Español / English).
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedLanguageProvider);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final language in AppLanguage.values)
          ChoiceChip(
            avatar: Text(language.flag),
            label: Text(language.label),
            selected: selected == language,
            onSelected: (_) {
              ref.read(selectedLanguageProvider.notifier).state = language;
            },
          ),
      ],
    );
  }
}
