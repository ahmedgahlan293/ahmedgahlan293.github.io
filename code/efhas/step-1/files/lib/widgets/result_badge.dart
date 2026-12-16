import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/check_item.dart';
import '../models/settings_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_scope.dart';
import 'segmented_progress_bar.dart';

/// شارة النتيجة التركوازية: «٧ من ٩ سليم» + وقت آخر فحص + شريط التقدم.
class ResultBadge extends StatelessWidget {
  const ResultBadge({
    super.key,
    required this.passed,
    required this.total,
    required this.statuses,
    required this.lastCheckTime,
  });

  final int passed;
  final int total;
  final List<CheckStatus> statuses;
  final DateTime lastCheckTime;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final SettingsModel settings = AppScope.of(context);
    final AppColors colors = context.colors;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.resultOf(
                        settings.numerals.number(passed),
                        settings.numerals.number(total),
                      ),
                      style: AppTextStyles.badgeValue
                          .copyWith(color: colors.onPrimary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.lastCheck(
                        settings.numerals.clock(
                          lastCheckTime,
                          isArabic: l10n.isArabic,
                        ),
                      ),
                      style: AppTextStyles.badgeCaption.copyWith(
                        color: AppColors.onPrimaryMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: AppColors.onPrimaryMuted,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.verified_rounded,
                  size: 22,
                  color: colors.header,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SegmentedProgressBar(statuses: statuses),
        ],
      ),
    );
  }
}
