import 'package:flutter/material.dart';

import 'check_item.dart';

/// الاختبارات التسعة بترتيبها الثابت.
/// في الخطوة الأولى الحالة ثابتة (٧ تم، ١ فشل، ١ لم يُفحص) عشان الشكل يبان
/// على التليفون. في الخطوة الجاية الحالة هتتغير من نتيجة الفحص الحقيقي.
class ChecksRepository {
  const ChecksRepository._();

  static const List<CheckItem> demoChecks = <CheckItem>[
    CheckItem(
      id: 'screen',
      icon: Icons.smartphone_rounded,
      status: CheckStatus.passed,
    ),
    CheckItem(
      id: 'touch',
      icon: Icons.touch_app_rounded,
      status: CheckStatus.passed,
    ),
    CheckItem(
      id: 'camera',
      icon: Icons.photo_camera_rounded,
      status: CheckStatus.passed,
    ),
    CheckItem(
      id: 'speaker',
      icon: Icons.volume_up_rounded,
      status: CheckStatus.passed,
    ),
    CheckItem(
      id: 'microphone',
      icon: Icons.mic_rounded,
      status: CheckStatus.passed,
    ),
    CheckItem(
      id: 'sensors',
      icon: Icons.sensors_rounded,
      status: CheckStatus.passed,
    ),
    CheckItem(
      id: 'battery',
      icon: Icons.battery_full_rounded,
      status: CheckStatus.failed,
    ),
    CheckItem(
      id: 'charging',
      icon: Icons.bolt_rounded,
      status: CheckStatus.passed,
    ),
    CheckItem(
      id: 'network',
      icon: Icons.wifi_rounded,
      status: CheckStatus.notTested,
    ),
  ];

  /// وقت آخر فحص في الشكل التجريبي (٩:٣٨ مساءً زي الموك أب).
  static final DateTime demoLastCheckTime = DateTime(2026, 1, 1, 21, 38);

  static int passedCount(List<CheckItem> checks) =>
      checks.where((CheckItem item) => item.status == CheckStatus.passed).length;
}
