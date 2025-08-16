import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLocalizations {
  static const String _languageKey = 'language_code';
  static const String _countryKey = 'country_code';
  
  static const Locale _defaultLocale = Locale('en', 'US');
  static const List<Locale> _supportedLocales = [
    Locale('en', 'US'),
    Locale('hi', 'IN'),
  ];

  static const List<LocalizationsDelegate<dynamic>> _localizationsDelegates = [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static List<Locale> get supportedLocales => _supportedLocales;
  static List<LocalizationsDelegate<dynamic>> get localizationsDelegates => _localizationsDelegates;
  static Locale get defaultLocale => _defaultLocale;

  static Future<Locale> getLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languageKey) ?? 'en';
    final countryCode = prefs.getString(_countryKey) ?? 'US';
    return Locale(languageCode, countryCode);
  }

  static Future<void> setLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, locale.languageCode);
    await prefs.setString(_countryKey, locale.countryCode ?? '');
  }

  static Future<void> setLanguage(String languageCode) async {
    final countryCode = languageCode == 'hi' ? 'IN' : 'US';
    await setLocale(Locale(languageCode, countryCode));
  }

  static String getLanguageName(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'English';
      case 'hi':
        return 'हिंदी';
      default:
        return 'English';
    }
  }

  static String getLanguageNativeName(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'English';
      case 'hi':
        return 'हिंदी';
      default:
        return 'English';
    }
  }
} 