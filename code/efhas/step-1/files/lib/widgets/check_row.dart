import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/check_item.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// صف واحد من الاختبارات: أيقونة + الاسم + سطر توضيحي + شريحة الحالة.
class CheckRow extends StatelessWidget {
  const CheckRow({super.key, required this.item});

  final CheckItem item;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AppColors colors = context.colors;
    final _StatusStyle style = _StatusStyle.of(item.status, colors);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Row(
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: style.iconBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, size: 20, color: style.foreground),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.checkTitle(item.id),
                  style: AppTextStyles.rowTitle
                      .copyWith(color: colors.textPrimary),
                ),
                const SizedBox(height: 3),
                Text(
                  l10n.checkSubtitle(item.id),
                  style: AppTextStyles.rowSubtitle
                      .copyWith(color: colors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: style.chipBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(style.icon, size: 13, color: style.foreground),
                const SizedBox(width: 4),
                Text(
                  style.label(l10n),
                  style: AppTextStyles.statusChip
                      .copyWith(color: style.foreground),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusStyle {
  const _StatusStyle({
    required this.foreground,
    required this.iconBackground,
    required this.chipBackground,
    required this.icon,
    required this.label,
  });

  final Color foreground;
  final Color iconBackground;
  final Color chipBackground;
  final IconData icon;
  final String Function(AppLocalizations l10n) label;

  static _StatusStyle of(CheckStatus status, AppColors colors) {
    switch (status) {
      case CheckStatus.passed:
        return _StatusStyle(
          foreground: colors.success,
          iconBackground: colors.successBackground,
          chipBackground: colors.successBackground,
          icon: Icons.check_rounded,
          label: (AppLocalizations l10n) => l10n.statusPassed,
        );
      case CheckStatus.failed:
        return _StatusStyle(
          foreground: colors.failure,
          iconBackground: colors.failureBackground,
          chipBackground: colors.failureBackground,
          icon: Icons.close_rounded,
          label: (AppLocalizations l10n) => l10n.statusFailed,
        );
      case CheckStatus.notTested:
        return _StatusStyle(
          foreground: colors.notTested,
          iconBackground: colors.notTestedBackground,
          chipBackground: colors.notTestedBackground,
          icon: Icons.remove_rounded,
          label: (AppLocalizations l10n) => l10n.statusNotTested,
        );
    }
  }
}
