import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';
import '../models/settings_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_scope.dart';

/// صفحة الإعدادات بنفس بنود تطبيق «رحلة نملة»:
/// الوضع، اللغة، الأرقام، سياسة الخصوصية، مشاركة، تقييم.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final SettingsModel settings = AppScope.of(context);
    final AppColors colors = context.colors;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.header,
        foregroundColor: colors.onHeader,
        elevation: 0,
        title: Text(
          l10n.settings,
          style: AppTextStyles.titleMedium.copyWith(color: colors.onHeader),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: <Widget>[
          _SettingsCard(
            children: <Widget>[
              _SettingsTile(
                icon: Icons.brightness_6_rounded,
                title: l10n.settingsTheme,
                value: _themeLabel(l10n, settings.themeChoice),
                onTap: () => _pickTheme(context),
              ),
              _divider(context, colors),
              _SettingsTile(
                icon: Icons.translate_rounded,
                title: l10n.settingsLanguage,
                value: _languageLabel(l10n, settings.language),
                onTap: () => _pickLanguage(context),
              ),
              _divider(context, colors),
              _SettingsTile(
                icon: Icons.pin_rounded,
                title: l10n.settingsNumerals,
                value: _numeralsLabel(l10n, settings.numeralStyle),
                onTap: () => _pickNumerals(context),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _SettingsCard(
            children: <Widget>[
              _SettingsTile(
                icon: Icons.privacy_tip_outlined,
                title: l10n.privacyPolicy,
                onTap: () => _showPrivacy(context),
              ),
              _divider(context, colors),
              _SettingsTile(
                icon: Icons.share_outlined,
                title: l10n.shareApp,
                onTap: () => _share(context),
              ),
              _divider(context, colors),
              _SettingsTile(
                icon: Icons.star_outline_rounded,
                title: l10n.rateApp,
                onTap: () => _showRate(context),
              ),
            ],
          ),
          const SizedBox(height: 26),
          Column(
            children: <Widget>[
              Text(
                l10n.appName,
                style: AppTextStyles.rowTitle.copyWith(color: colors.primary),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.version(settings.numerals.digits('1.0.0')),
                style: AppTextStyles.rowSubtitle
                    .copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context, AppColors colors) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    return Divider(
      height: 1,
      thickness: 1,
      color: colors.divider,
      indent: isRtl ? 0 : 56,
      endIndent: isRtl ? 56 : 0,
    );
  }

  String _themeLabel(AppLocalizations l10n, AppThemeChoice choice) {
    switch (choice) {
      case AppThemeChoice.light:
        return l10n.themeLight;
      case AppThemeChoice.dark:
        return l10n.themeDark;
      case AppThemeChoice.system:
        return l10n.themeAuto;
    }
  }

  String _languageLabel(AppLocalizations l10n, AppLanguage language) {
    switch (language) {
      case AppLanguage.ar:
        return l10n.languageArabic;
      case AppLanguage.en:
        return l10n.languageEnglish;
    }
  }

  String _numeralsLabel(AppLocalizations l10n, NumeralStyle style) {
    switch (style) {
      case NumeralStyle.arabic:
        return l10n.numeralsArabic;
      case NumeralStyle.english:
        return l10n.numeralsEnglish;
    }
  }

  Future<void> _pickTheme(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final SettingsModel settings = AppScope.of(context);
    final AppThemeChoice? choice = await _showChoices<AppThemeChoice>(
      context,
      title: l10n.settingsTheme,
      current: settings.themeChoice,
      options: <_Choice<AppThemeChoice>>[
        _Choice<AppThemeChoice>(
          value: AppThemeChoice.light,
          label: l10n.themeLight,
          icon: Icons.light_mode_rounded,
        ),
        _Choice<AppThemeChoice>(
          value: AppThemeChoice.dark,
          label: l10n.themeDark,
          icon: Icons.dark_mode_rounded,
        ),
        _Choice<AppThemeChoice>(
          value: AppThemeChoice.system,
          label: l10n.themeAuto,
          icon: Icons.brightness_auto_rounded,
        ),
      ],
    );
    if (choice != null) {
      await settings.setThemeChoice(choice);
    }
  }

  Future<void> _pickLanguage(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final SettingsModel settings = AppScope.of(context);
    final AppLanguage? choice = await _showChoices<AppLanguage>(
      context,
      title: l10n.settingsLanguage,
      current: settings.language,
      options: <_Choice<AppLanguage>>[
        _Choice<AppLanguage>(
          value: AppLanguage.ar,
          label: l10n.languageArabic,
          icon: Icons.language_rounded,
        ),
        _Choice<AppLanguage>(
          value: AppLanguage.en,
          label: l10n.languageEnglish,
          icon: Icons.text_fields_rounded,
        ),
      ],
    );
    if (choice != null) {
      await settings.setLanguage(choice);
    }
  }

  Future<void> _pickNumerals(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final SettingsModel settings = AppScope.of(context);
    final NumeralStyle? choice = await _showChoices<NumeralStyle>(
      context,
      title: l10n.settingsNumerals,
      current: settings.numeralStyle,
      options: <_Choice<NumeralStyle>>[
        _Choice<NumeralStyle>(
          value: NumeralStyle.arabic,
          label: l10n.numeralsArabic,
          icon: Icons.format_list_numbered_rounded,
        ),
        _Choice<NumeralStyle>(
          value: NumeralStyle.english,
          label: l10n.numeralsEnglish,
          icon: Icons.numbers_rounded,
        ),
      ],
    );
    if (choice != null) {
      await settings.setNumeralStyle(choice);
    }
  }

  Future<T?> _showChoices<T>(
    BuildContext context, {
    required String title,
    required T current,
    required List<_Choice<T>> options,
  }) {
    final AppColors colors = context.colors;
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: colors.surface,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 2, bottom: 6),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.titleMedium
                        .copyWith(color: colors.textPrimary),
                  ),
                ),
                for (final _Choice<T> option in options)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    leading: Icon(
                      option.icon,
                      color: option.value == current
                          ? colors.primary
                          : colors.textSecondary,
                    ),
                    title: Text(
                      option.label,
                      style: AppTextStyles.rowTitle
                          .copyWith(color: colors.textPrimary),
                    ),
                    trailing: option.value == current
                        ? Icon(
                            Icons.check_circle_rounded,
                            color: colors.primary,
                          )
                        : null,
                    onTap: () => Navigator.of(sheetContext).pop(option.value),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showPrivacy(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AppColors colors = context.colors;
    return showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text(
            l10n.privacyTitle,
            style: AppTextStyles.titleMedium.copyWith(color: colors.textPrimary),
          ),
          content: SingleChildScrollView(
            child: Text(
              l10n.privacyBody,
              style: AppTextStyles.bodyMedium
                  .copyWith(color: colors.textSecondary),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                l10n.close,
                style: AppTextStyles.rowTitle.copyWith(color: colors.primary),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _share(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: l10n.shareMessage));
    messenger.showSnackBar(
      SnackBar(
        content: Text(l10n.shareCopied),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _showRate(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AppColors colors = context.colors;
    return showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: colors.surface,
          title: Text(
            l10n.rateTitle,
            style: AppTextStyles.titleMedium.copyWith(color: colors.textPrimary),
          ),
          content: Text(
            l10n.rateBody,
            style: AppTextStyles.bodyMedium.copyWith(color: colors.textSecondary),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                l10n.done,
                style: AppTextStyles.rowTitle.copyWith(color: colors.primary),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Choice<T> {
  const _Choice({
    required this.value,
    required this.label,
    required this.icon,
  });

  final T value;
  final String label;
  final IconData icon;
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    return Card(
      color: colors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: colors.divider),
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    this.value,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: colors.textSecondary, size: 22),
      title: Text(
        title,
        style: AppTextStyles.rowTitle.copyWith(color: colors.textPrimary),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (value != null)
            Text(
              value!,
              style: AppTextStyles.settingsValue
                  .copyWith(color: colors.textSecondary),
            ),
          const SizedBox(width: 4),
          Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: colors.textSecondary,
          ),
        ],
      ),
    );
  }
}
