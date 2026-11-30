import 'package:cinemapedia/config/i18n/app_strings.dart';
import 'package:cinemapedia/domain/entities/app_language.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Idioma activo de la aplicación (interfaz + contenido de TMDB).
final selectedLanguageProvider = StateProvider<AppLanguage>(
  (ref) => AppLanguage.es,
);

/// Textos traducidos según el idioma activo.
final stringsProvider = Provider<AppStrings>(
  (ref) => AppStrings(ref.watch(selectedLanguageProvider)),
);
