import 'package:flutter/material.dart';

class LanguageState extends ChangeNotifier {
  static final LanguageState _instance = LanguageState._internal();
  factory LanguageState() => _instance;
  LanguageState._internal();

  Locale _locale = const Locale('en');
  String _languageName = 'English';

  Locale get locale => _locale;
  String get languageName => _languageName;

  static const Map<String, Locale> _localeMap = {
    'English':  Locale('en'),
    'Hindi':    Locale('hi'),
    'Marathi':  Locale('mr'),
  };

  void setLanguage(String name) {
    final locale = _localeMap[name];
    if (locale == null) return;
    _locale = locale;
    _languageName = name;
    notifyListeners();
  }
}

final languageState = LanguageState();
