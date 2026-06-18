// lib/core/services/language_service.dart
import 'package:flutter/material.dart';

class LanguageService extends ChangeNotifier {
  static final LanguageService _instance = LanguageService._internal();
  factory LanguageService() => _instance;
  LanguageService._internal();

  String _languageCode = 'id';

  String get languageCode => _languageCode;

  bool get isArabic => _languageCode == 'ar';
  bool get isEnglish => _languageCode == 'en';
  bool get isIndonesian => _languageCode == 'id';

  TextDirection get textDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;

  void setLanguage(String code) {
    if (_languageCode != code) {
      _languageCode = code;
      notifyListeners();
    }
  }

  String t(String id, String en, String ar) {
    switch (_languageCode) {
      case 'en':
        return en;
      case 'ar':
        return ar;
      default:
        return id;
    }
  }
}
