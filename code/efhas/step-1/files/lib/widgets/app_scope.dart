import 'package:flutter/widgets.dart';

import '../models/settings_model.dart';

/// بيوصل الإعدادات لكل الشاشات، وأي تغيير فيها بيعيد بناء اللي بيعتمد عليها.
class AppScope extends InheritedNotifier<SettingsModel> {
  const AppScope({
    super.key,
    required SettingsModel settings,
    required Widget child,
  }) : super(notifier: settings, child: child);

  static SettingsModel of(BuildContext context) {
    final AppScope? scope =
        context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope لازم يكون فوق الشاشة في الشجرة');
    return scope!.notifier!;
  }
}
