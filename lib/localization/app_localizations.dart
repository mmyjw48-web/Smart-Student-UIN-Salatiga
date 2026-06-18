// lib/localization/app_localizations.dart
import 'id.dart';
import 'en.dart';
import 'ar.dart';

class AppLocalizations {
  final String languageCode;

  AppLocalizations(this.languageCode);

  static AppLocalizations of(String code) => AppLocalizations(code);

  Map<String, String> get _strings {
    switch (languageCode) {
      case 'en':
        return enStrings;
      case 'ar':
        return arStrings;
      case 'id':
      default:
        return idStrings;
    }
  }

  String translate(String key) {
    return _strings[key] ?? key;
  }
}
