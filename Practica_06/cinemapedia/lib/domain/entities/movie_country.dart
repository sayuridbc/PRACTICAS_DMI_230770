import 'package:cinemapedia/domain/entities/app_language.dart';

class MovieCountry {
  final String code;
  final String name;
  final String shortName;
  final String flag;
  final String nameEn;
  final String shortNameEn;

  const MovieCountry({
    required this.code,
    required this.name,
    required this.shortName,
    required this.flag,
    String? nameEn,
    String? shortNameEn,
  }) : nameEn = nameEn ?? name,
       shortNameEn = shortNameEn ?? shortName;

  static const usa = MovieCountry(
    code: 'US',
    name: 'Estados Unidos',
    shortName: 'USA',
    flag: '🇺🇸',
    nameEn: 'United States',
  );
  static const mexico = MovieCountry(
    code: 'MX',
    name: 'México',
    shortName: 'MÉX',
    flag: '🇲🇽',
    nameEn: 'Mexico',
    shortNameEn: 'MEX',
  );
  static const germany = MovieCountry(
    code: 'DE',
    name: 'Alemania',
    shortName: 'ALEMANIA',
    flag: '🇩🇪',
    nameEn: 'Germany',
    shortNameEn: 'GERMANY',
  );
  static const japan = MovieCountry(
    code: 'JP',
    name: 'Japón',
    shortName: 'JAP',
    flag: '🇯🇵',
    nameEn: 'Japan',
    shortNameEn: 'JPN',
  );

  static const supported = [usa, mexico, germany, japan];

  String nameFor(AppLanguage language) => language.isEnglish ? nameEn : name;

  String shortNameFor(AppLanguage language) =>
      language.isEnglish ? shortNameEn : shortName;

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
