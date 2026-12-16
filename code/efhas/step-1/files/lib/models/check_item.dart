import 'package:flutter/widgets.dart';

/// حالة الاختبار.
enum CheckStatus { passed, failed, notTested }

/// اختبار واحد في قائمة الاختبارات التسعة.
class CheckItem {
  const CheckItem({
    required this.id,
    required this.icon,
    required this.status,
  });

  /// المعرّف بيستخدم في مفاتيح الترجمة: check_<id>_title و check_<id>_subtitle.
  final String id;

  final IconData icon;

  final CheckStatus status;
}
