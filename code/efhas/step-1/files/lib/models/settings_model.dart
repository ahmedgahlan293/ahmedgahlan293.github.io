import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/numeral_format.dart';

/// خيارات الوضع في صفحة الإعدادات.
enum AppThemeChoice { light, dark, system }

/// لغة الواجهة.
enum AppLanguage { ar, en }

/// شكل الأرقام.
enum NumeralStyle { arabic, english }

/// إعدادات المستخدم: الوضع واللغة والأرقام.
/// بتتحفظ على الجهاز بـ shared_preferences، ومفيش أي حاجة بتطلع من التليفون.
class SettingsModel extends ChangeNotifier {
  SettingsModel._(
    this._prefs,
    this._themeChoice,
    this._language,
    this._numerals,
  );

  static const String _themeKey = 'settings.theme';
  static const String _languageKey = 'settings.language';
  static const String _numeralsKey = 'settings.numerals';

  final SharedPreferences _prefs;

  AppThemeChoice _themeChoice;
  AppLanguage _language;
  NumeralStyle _numerals;

  static Future<SettingsModel> load() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return SettingsModel._(
      prefs,
      _readTheme(prefs.getString(_themeKey)),
      _readLanguage(prefs.getString(_languageKey)),
      _readNumerals(prefs.getString(_numeralsKey)),
    );
  }

  static AppThemeChoice _readTheme(String? value) {
    switch (value) {
      case 'light':
        return AppThemeChoice.light;
      case 'dark':
        return AppThemeChoice.dark;
      default:
        return AppThemeChoice.system;
    }
  }

  static AppLanguage _readLanguage(String? value) {
    switch (value) {
      case 'en':
        return AppLanguage.en;
      default:
        return AppLanguage.ar;
    }
  }

  static NumeralStyle _readNumerals(String? value) {
    switch (value) {
      case 'english':
        return NumeralStyle.english;
      default:
        return NumeralStyle.arabic;
    }
  }

  AppThemeChoice get themeChoice => _themeChoice;
  AppLanguage get language => _language;
  NumeralStyle get numeralStyle => _numerals;

  ThemeMode get themeMode {
    switch (_themeChoice) {
      case AppThemeChoice.light:
        return ThemeMode.light;
      case AppThemeChoice.dark:
        return ThemeMode.dark;
      case AppThemeChoice.system:
        return ThemeMode.system;
    }
  }

  Locale get locale => Locale(_language == AppLanguage.ar ? 'ar' : 'en');

  bool get isArabic => _language == AppLanguage.ar;

  bool get useArabicNumerals => _numerals == NumeralStyle.arabic;

  NumeralFormat get numerals =>
      NumeralFormat(arabicIndic: useArabicNumerals);

  Future<void> setThemeChoice(AppThemeChoice value) async {
    if (value == _themeChoice) return;
    _themeChoice = value;
    notifyListeners();
    await _prefs.setString(_themeKey, value.name);
  }

  Future<void> setLanguage(AppLanguage value) async {
    if (value == _language) return;
    _language = value;
    notifyListeners();
    await _prefs.setString(_languageKey, value.name);
  }

  Future<void> setNumeralStyle(NumeralStyle value) async {
    if (value == _numerals) return;
    _numerals = value;
    notifyListeners();
    await _prefs.setString(_numeralsKey, value.name);
  }
}
