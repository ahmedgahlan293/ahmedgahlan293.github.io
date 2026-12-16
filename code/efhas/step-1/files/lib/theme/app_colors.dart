import 'package:flutter/material.dart';

/// ألوان التطبيق: باليت C التركوازي، نسخة فاتحة ونسخة غامقة.
/// كل لون مستخدم في الشاشات جاي من هنا، مفيش لون مكتوب جوه أي widget.
@immutable
class AppColors {
  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.textPrimary,
    required this.textSecondary,
    required this.divider,
    required this.success,
    required this.successBackground,
    required this.failure,
    required this.failureBackground,
    required this.notTested,
    required this.notTestedBackground,
    required this.header,
    required this.onHeader,
    required this.progressPassed,
    required this.progressFailed,
    required this.progressPending,
  });

  /// التركواز الأساسي: الزرار والشريط العلوي.
  final Color primary;

  /// النص والأيقونات اللي فوق التركواز (غامق عشان التباين).
  final Color onPrimary;

  /// خلفية الشاشة.
  final Color background;

  /// خلفية الكروت.
  final Color surface;

  /// خلفية ثانوية خفيفة (زي شريحة العدد).
  final Color surfaceAlt;

  final Color textPrimary;
  final Color textSecondary;
  final Color divider;

  /// حالة «تم».
  final Color success;
  final Color successBackground;

  /// حالة «فشل».
  final Color failure;
  final Color failureBackground;

  /// حالة «لم يُفحص».
  final Color notTested;
  final Color notTestedBackground;

  /// الشريط العلوي.
  final Color header;
  final Color onHeader;

  /// مقاطع شريط التقدم.
  final Color progressPassed;
  final Color progressFailed;
  final Color progressPending;

  /// نص غامق شفاف فوق التركواز (السطر الثانوي جوه شارة النتيجة).
  static const Color onPrimaryMuted = Color(0xA606302E);

  static const AppColors light = AppColors(
    primary: Color(0xFF2BC4BC),
    onPrimary: Color(0xFF06302E),
    background: Color(0xFFF1F8F7),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFE8F2F1),
    textPrimary: Color(0xFF0B1F1E),
    textSecondary: Color(0xFF5A6E6C),
    divider: Color(0xFFE1ECEA),
    success: Color(0xFF12A594),
    successBackground: Color(0xFFDFF5F1),
    failure: Color(0xFFE5534B),
    failureBackground: Color(0xFFFDEBEA),
    notTested: Color(0xFF7C8F8D),
    notTestedBackground: Color(0xFFEDF1F0),
    header: Color(0xFF2BC4BC),
    onHeader: Color(0xFF06302E),
    progressPassed: Color(0xFF06302E),
    progressFailed: Color(0xFFE5534B),
    progressPending: Color(0x73FFFFFF),
  );

  static const AppColors dark = AppColors(
    primary: Color(0xFF2BC4BC),
    onPrimary: Color(0xFF062B29),
    background: Color(0xFF0B1517),
    surface: Color(0xFF122226),
    surfaceAlt: Color(0xFF16292D),
    textPrimary: Color(0xFFE9F4F3),
    textSecondary: Color(0xFF9CB2B0),
    divider: Color(0xFF1E3135),
    success: Color(0xFF2BC4BC),
    successBackground: Color(0xFF0F3B37),
    failure: Color(0xFFFF6B5E),
    failureBackground: Color(0xFF3A1E1C),
    notTested: Color(0xFFA9BEBC),
    notTestedBackground: Color(0xFF1B2A2D),
    header: Color(0xFF2BC4BC),
    onHeader: Color(0xFF062B29),
    progressPassed: Color(0xFF06302E),
    progressFailed: Color(0xFFE5534B),
    progressPending: Color(0x73FFFFFF),
  );
}

/// أي widget ياخد الألوان الصح حسب الوضع الحالي.
extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).brightness == Brightness.dark
      ? AppColors.dark
      : AppColors.light;
}
