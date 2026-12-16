import 'package:flutter/material.dart';

/// كل نصوص التطبيق بالعربي والإنجليزي.
/// مفيش أي نص مكتوب جوه الـ widgets نفسها.
class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  static AppLocalizations of(BuildContext context) {
    final AppLocalizations? value =
        Localizations.of<AppLocalizations>(context, AppLocalizations);
    return value ?? const AppLocalizations(Locale('ar'));
  }

  bool get isArabic => locale.languageCode == 'ar';

  String _t(String key) {
    final Map<String, String>? entry = _values[key];
    if (entry == null) return key;
    return entry[locale.languageCode] ?? entry['en'] ?? key;
  }

  String _fill(String key, Map<String, String> variables) {
    String result = _t(key);
    variables.forEach((String name, String value) {
      result = result.replaceAll('{$name}', value);
    });
    return result;
  }

  String get appName => _t('appName');
  String get appTitle => _t('appTitle');
  String get appSubtitle => _t('appSubtitle');
  String get settings => _t('settings');
  String get checks => _t('checks');
  String get startCheck => _t('startCheck');
  String get comingSoonTitle => _t('comingSoonTitle');
  String get comingSoonBody => _t('comingSoonBody');
  String get done => _t('done');
  String get statusPassed => _t('statusPassed');
  String get statusFailed => _t('statusFailed');
  String get statusNotTested => _t('statusNotTested');
  String get settingsTheme => _t('settingsTheme');
  String get themeLight => _t('themeLight');
  String get themeDark => _t('themeDark');
  String get themeAuto => _t('themeAuto');
  String get settingsLanguage => _t('settingsLanguage');
  String get languageArabic => _t('languageArabic');
  String get languageEnglish => _t('languageEnglish');
  String get settingsNumerals => _t('settingsNumerals');
  String get numeralsArabic => _t('numeralsArabic');
  String get numeralsEnglish => _t('numeralsEnglish');
  String get privacyPolicy => _t('privacyPolicy');
  String get privacyTitle => _t('privacyTitle');
  String get privacyBody => _t('privacyBody');
  String get shareApp => _t('shareApp');
  String get shareMessage => _t('shareMessage');
  String get shareCopied => _t('shareCopied');
  String get rateApp => _t('rateApp');
  String get rateTitle => _t('rateTitle');
  String get rateBody => _t('rateBody');
  String get close => _t('close');

  String resultOf(String passed, String total) =>
      _fill('resultOf', <String, String>{'passed': passed, 'total': total});

  String checksCount(String count) =>
      _fill('checksCount', <String, String>{'count': count});

  String lastCheck(String time) =>
      _fill('lastCheck', <String, String>{'time': time});

  String version(String value) =>
      _fill('version', <String, String>{'version': value});

  String checkTitle(String id) => _t('check_${id}_title');

  String checkSubtitle(String id) => _t('check_${id}_subtitle');
}

class AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales
          .map((Locale item) => item.languageCode)
          .contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}

const Map<String, Map<String, String>> _values = <String, Map<String, String>>{
  'appName': <String, String>{
    'ar': 'افحص',
    'en': 'Efhas',
  },
  'appTitle': <String, String>{
    'ar': 'فحص الموبايل',
    'en': 'Phone check',
  },
  'appSubtitle': <String, String>{
    'ar': 'افحص المستعمل قبل ما تشتري',
    'en': 'Check a used phone before you buy',
  },
  'settings': <String, String>{
    'ar': 'الإعدادات',
    'en': 'Settings',
  },
  'checks': <String, String>{
    'ar': 'الاختبارات',
    'en': 'Tests',
  },
  'checksCount': <String, String>{
    'ar': '{count} اختبارات',
    'en': '{count} tests',
  },
  'resultOf': <String, String>{
    'ar': '{passed} من {total} سليم',
    'en': '{passed} of {total} passed',
  },
  'lastCheck': <String, String>{
    'ar': 'آخر فحص {time}',
    'en': 'Last check {time}',
  },
  'startCheck': <String, String>{
    'ar': 'ابدأ الفحص',
    'en': 'Start the check',
  },
  'comingSoonTitle': <String, String>{
    'ar': 'قريبًا',
    'en': 'Coming soon',
  },
  'comingSoonBody': <String, String>{
    'ar': 'الفحص الحقيقي هيتضاف في الخطوة الجاية. دلوقتي دي شاشة الشكل النهائي بس.',
    'en': 'The real tests come in the next step. For now this screen shows the final design only.',
  },
  'done': <String, String>{
    'ar': 'تمام',
    'en': 'Got it',
  },
  'close': <String, String>{
    'ar': 'إغلاق',
    'en': 'Close',
  },
  'statusPassed': <String, String>{
    'ar': 'تم',
    'en': 'Passed',
  },
  'statusFailed': <String, String>{
    'ar': 'فشل',
    'en': 'Failed',
  },
  'statusNotTested': <String, String>{
    'ar': 'لم يُفحص',
    'en': 'Not tested',
  },
  'check_screen_title': <String, String>{
    'ar': 'الشاشة',
    'en': 'Screen',
  },
  'check_screen_subtitle': <String, String>{
    'ar': 'ألوان، بكسلات ميتة، خطوط',
    'en': 'Colours, dead pixels, lines',
  },
  'check_touch_title': <String, String>{
    'ar': 'اللمس',
    'en': 'Touch',
  },
  'check_touch_subtitle': <String, String>{
    'ar': 'كل حتة في الشاشة بتستجيب؟',
    'en': 'Does every part of the screen respond?',
  },
  'check_camera_title': <String, String>{
    'ar': 'الكاميرا',
    'en': 'Camera',
  },
  'check_camera_subtitle': <String, String>{
    'ar': 'الخلفية والأمامية والفلاش',
    'en': 'Rear, front and flash',
  },
  'check_speaker_title': <String, String>{
    'ar': 'الصوت',
    'en': 'Speaker',
  },
  'check_speaker_subtitle': <String, String>{
    'ar': 'السماعة والجرس',
    'en': 'Speaker and earpiece',
  },
  'check_microphone_title': <String, String>{
    'ar': 'الميكروفون',
    'en': 'Microphone',
  },
  'check_microphone_subtitle': <String, String>{
    'ar': 'بيسجل وبيسمع كويس',
    'en': 'Records and hears clearly',
  },
  'check_sensors_title': <String, String>{
    'ar': 'الحساسات',
    'en': 'Sensors',
  },
  'check_sensors_subtitle': <String, String>{
    'ar': 'القرب والإضاءة والحركة',
    'en': 'Proximity, light and motion',
  },
  'check_battery_title': <String, String>{
    'ar': 'البطارية',
    'en': 'Battery',
  },
  'check_battery_subtitle': <String, String>{
    'ar': 'الصحة والحرارة',
    'en': 'Health and temperature',
  },
  'check_charging_title': <String, String>{
    'ar': 'الشحن',
    'en': 'Charging',
  },
  'check_charging_subtitle': <String, String>{
    'ar': 'الشاحن والكابل',
    'en': 'Charger and cable',
  },
  'check_network_title': <String, String>{
    'ar': 'الشبكة',
    'en': 'Network',
  },
  'check_network_subtitle': <String, String>{
    'ar': 'واي فاي والشريحة والإشارة',
    'en': 'Wi-Fi, SIM and signal',
  },
  'settingsTheme': <String, String>{
    'ar': 'الوضع',
    'en': 'Theme',
  },
  'themeLight': <String, String>{
    'ar': 'فاتح',
    'en': 'Light',
  },
  'themeDark': <String, String>{
    'ar': 'غامق',
    'en': 'Dark',
  },
  'themeAuto': <String, String>{
    'ar': 'تلقائي',
    'en': 'Auto',
  },
  'settingsLanguage': <String, String>{
    'ar': 'اللغة',
    'en': 'Language',
  },
  'languageArabic': <String, String>{
    'ar': 'عربي',
    'en': 'Arabic',
  },
  'languageEnglish': <String, String>{
    'ar': 'إنجليزي',
    'en': 'English',
  },
  'settingsNumerals': <String, String>{
    'ar': 'الأرقام',
    'en': 'Numerals',
  },
  'numeralsArabic': <String, String>{
    'ar': 'عربي (١٢٣)',
    'en': 'Arabic (١٢٣)',
  },
  'numeralsEnglish': <String, String>{
    'ar': 'إنجليزي (123)',
    'en': 'English (123)',
  },
  'privacyPolicy': <String, String>{
    'ar': 'سياسة الخصوصية',
    'en': 'Privacy policy',
  },
  'privacyTitle': <String, String>{
    'ar': 'سياسة الخصوصية',
    'en': 'Privacy policy',
  },
  'privacyBody': <String, String>{
    'ar': 'التطبيق بيشتغل على تليفونك من غير إنترنت. مفيش حساب، ومفيش رفع بيانات، ومفيش تتبع. الحاجة الوحيدة اللي بتتحفظ هي إعداداتك على جهازك.',
    'en': 'The app runs on your phone without internet. No account, no uploads, no tracking. The only thing saved is your settings on this device.',
  },
  'shareApp': <String, String>{
    'ar': 'مشاركة التطبيق',
    'en': 'Share the app',
  },
  'shareMessage': <String, String>{
    'ar': 'جرّب «افحص»: فحص الموبايل المستعمل قبل ما تشتري.',
    'en': 'Try «Efhas»: check a used phone before you buy.',
  },
  'shareCopied': <String, String>{
    'ar': 'اتنسخ النص، الصقه في أي تطبيق',
    'en': 'Text copied, paste it anywhere',
  },
  'rateApp': <String, String>{
    'ar': 'تقييم التطبيق',
    'en': 'Rate the app',
  },
  'rateTitle': <String, String>{
    'ar': 'التقييم',
    'en': 'Rate the app',
  },
  'rateBody': <String, String>{
    'ar': 'التطبيق لسه مش على جوجل بلاي. أول ما ينزل هتلاقي هنا لينك التقييم.',
    'en': 'The app is not on Google Play yet. Once it is live, the rating link will be here.',
  },
  'version': <String, String>{
    'ar': 'الإصدار {version}',
    'en': 'Version {version}',
  },
};
