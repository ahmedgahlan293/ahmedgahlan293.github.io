import 'package:efhas/main.dart';
import 'package:efhas/models/settings_model.dart';
import 'package:efhas/widgets/app_scope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('الرئيسية بتعرض الاختبارات وزرار الفحص',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SettingsModel settings = await SettingsModel.load();

    await tester.pumpWidget(
      AppScope(settings: settings, child: const EfhasApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('فحص الموبايل'), findsOneWidget);
    expect(find.text('ابدأ الفحص'), findsOneWidget);
    expect(find.text('البطارية'), findsOneWidget);
    expect(find.text('لم يُفحص'), findsOneWidget);
  });

  testWidgets('زرار الإعدادات بيفتح صفحة الإعدادات',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SettingsModel settings = await SettingsModel.load();

    await tester.pumpWidget(
      AppScope(settings: settings, child: const EfhasApp()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('سياسة الخصوصية'), findsOneWidget);
    expect(find.text('الأرقام'), findsOneWidget);
  });
}
