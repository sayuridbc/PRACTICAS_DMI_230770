/// Idiomas soportados por la aplicación.
///
/// [tmdbCode] es el valor que se envía a TMDB en el parámetro `language`
/// para que títulos, sinopsis y géneros lleguen traducidos.
enum AppLanguage {
  es(tmdbCode: 'es-MX', label: 'Español', flag: '🇲🇽'),
  en(tmdbCode: 'en-US', label: 'English', flag: '🇺🇸'),
  de(tmdbCode: 'de-DE', label: 'Deutsch', flag: '🇩🇪'),
  ja(tmdbCode: 'ja-JP', label: '日本語', flag: '🇯🇵');

  final String tmdbCode;
  final String label;
  final String flag;

  const AppLanguage({
    required this.tmdbCode,
    required this.label,
    required this.flag,
  });
}
