import 'package:cinemapedia/domain/entities/app_language.dart';

class MovieCountry {
  final String code;
  final String name;
  final String shortName;
  final String flag;
  final String nameEn;
  final String shortNameEn;
  final String nameDe;
  final String shortNameDe;
  final String nameJa;
  final String shortNameJa;
  final AppLanguage language;

  const MovieCountry({
    required this.code,
    required this.name,
    required this.shortName,
    required this.flag,
    required this.language,
    String? nameEn,
    String? shortNameEn,
    String? nameDe,
    String? shortNameDe,
    String? nameJa,
    String? shortNameJa,
  }) : nameEn = nameEn ?? name,
       shortNameEn = shortNameEn ?? shortName,
       nameDe = nameDe ?? name,
       shortNameDe = shortNameDe ?? shortName,
       nameJa = nameJa ?? name,
       shortNameJa = shortNameJa ?? shortName;

  static const usa = MovieCountry(
    code: 'US',
    name: 'Estados Unidos',
    shortName: 'USA',
    flag: '🇺🇸',
    language: AppLanguage.en,
    nameEn: 'United States',
    nameDe: 'Vereinigte Staaten',
    shortNameDe: 'USA',
    nameJa: 'アメリカ合衆国',
    shortNameJa: '米国',
  );
  static const mexico = MovieCountry(
    code: 'MX',
    name: 'México',
    shortName: 'MÉX',
    flag: '🇲🇽',
    language: AppLanguage.es,
    nameEn: 'Mexico',
    shortNameEn: 'MEX',
    nameDe: 'Mexiko',
    shortNameDe: 'MEX',
    nameJa: 'メキシコ',
    shortNameJa: 'メキシコ',
  );
  static const germany = MovieCountry(
    code: 'DE',
    name: 'Alemania',
    shortName: 'ALEMANIA',
    flag: '🇩🇪',
    language: AppLanguage.de,
    nameEn: 'Germany',
    shortNameEn: 'GERMANY',
    nameDe: 'Deutschland',
    shortNameDe: 'DE',
    nameJa: 'ドイツ',
    shortNameJa: 'ドイツ',
  );
  static const japan = MovieCountry(
    code: 'JP',
    name: 'Japón',
    shortName: 'JAP',
    flag: '🇯🇵',
    language: AppLanguage.ja,
    nameEn: 'Japan',
    shortNameEn: 'JPN',
    nameDe: 'Japan',
    shortNameDe: 'JP',
    nameJa: '日本',
    shortNameJa: '日本',
  );

  static const supported = [usa, mexico, germany, japan];

  String nameFor(AppLanguage language) => switch (language) {
    AppLanguage.es => name,
    AppLanguage.en => nameEn,
    AppLanguage.de => nameDe,
    AppLanguage.ja => nameJa,
  };

  String shortNameFor(AppLanguage language) => switch (language) {
    AppLanguage.es => shortName,
    AppLanguage.en => shortNameEn,
    AppLanguage.de => shortNameDe,
    AppLanguage.ja => shortNameJa,
  };

  static String flagForCode(String code) {
    final normalizedCode = code.toUpperCase();
    for (final country in supported) {
      if (country.code == normalizedCode) return country.flag;
    }

    if (normalizedCode.length != 2 ||
        !RegExp(r'^[A-Z]{2}$').hasMatch(normalizedCode)) {
      return '🌍';
    }

    return String.fromCharCodes(
      normalizedCode.codeUnits.map((unit) => 0x1F1E6 + unit - 0x41),
    );
  }
}
