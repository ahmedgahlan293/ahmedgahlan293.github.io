import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// ورقة «قريبًا» اللي بتظهر لما يدوس «ابدأ الفحص» في الخطوة الأولى.
Future<void> showComingSoonSheet(BuildContext context) {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final AppColors colors = context.colors;

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: colors.surface,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (BuildContext sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colors.successBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.hourglass_bottom_rounded,
                  size: 26,
                  color: colors.success,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.comingSoonTitle,
                style: AppTextStyles.titleMedium
                    .copyWith(color: colors.textPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.comingSoonBody,
                textAlign: TextAlign.center,
                style: AppTextStyles.rowSubtitle
                    .copyWith(color: colors.textSecondary),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.primary,
                    foregroundColor: colors.onPrimary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    l10n.done,
                    style: AppTextStyles.button
                        .copyWith(color: colors.onPrimary),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
