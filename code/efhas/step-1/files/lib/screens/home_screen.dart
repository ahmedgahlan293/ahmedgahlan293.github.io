import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/check_item.dart';
import '../models/checks_repository.dart';
import '../models/settings_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_scope.dart';
import '../widgets/check_row.dart';
import '../widgets/coming_soon_sheet.dart';
import '../widgets/primary_button.dart';
import '../widgets/result_badge.dart';
import 'settings_screen.dart';

/// الشاشة الرئيسية: الشريط التركوازي، شارة النتيجة، الاختبارات التسعة، وزرار الفحص.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final SettingsModel settings = AppScope.of(context);
    final AppColors colors = context.colors;
    final List<CheckItem> checks = ChecksRepository.demoChecks;
    final int passed = ChecksRepository.passedCount(checks);

    return Scaffold(
      backgroundColor: colors.background,
      body: Column(
        children: <Widget>[
          _Header(
            title: l10n.appTitle,
            subtitle: l10n.appSubtitle,
            settingsTooltip: l10n.settings,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              children: <Widget>[
                ResultBadge(
                  passed: passed,
                  total: checks.length,
                  statuses: checks
                      .map((CheckItem item) => item.status)
                      .toList(growable: false),
                  lastCheckTime: ChecksRepository.demoLastCheckTime,
                ),
                const SizedBox(height: 18),
                _SectionHeader(
                  title: l10n.checks,
                  countLabel: l10n.checksCount(
                    settings.numerals.number(checks.length),
                  ),
                ),
                const SizedBox(height: 10),
                _ChecksCard(checks: checks),
              ],
            ),
          ),
          _BottomBar(label: l10n.startCheck),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.title,
    required this.subtitle,
    required this.settingsTooltip,
  });

  final String title;
  final String subtitle;
  final String settingsTooltip;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    return Container(
      color: colors.header,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 6, 16),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: AppTextStyles.headerTitle
                          .copyWith(color: colors.onHeader),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: AppTextStyles.headerSubtitle
                          .copyWith(color: colors.onHeader),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: settingsTooltip,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (BuildContext routeContext) =>
                          const SettingsScreen(),
                    ),
                  );
                },
                icon: Icon(
                  Icons.settings_outlined,
                  color: colors.onHeader,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.countLabel});

  final String title;
  final String countLabel;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    return Row(
      children: <Widget>[
        Text(
          title,
          style: AppTextStyles.titleMedium.copyWith(color: colors.textPrimary),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            countLabel,
            style: AppTextStyles.rowSubtitle
                .copyWith(color: colors.textSecondary),
          ),
        ),
      ],
    );
  }
}

class _ChecksCard extends StatelessWidget {
  const _ChecksCard({required this.checks});

  final List<CheckItem> checks;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    final List<Widget> children = <Widget>[];
    for (int index = 0; index < checks.length; index++) {
      if (index > 0) {
        children.add(
          Divider(
            height: 1,
            thickness: 1,
            color: colors.divider,
            indent: 14,
            endIndent: 14,
          ),
        );
      }
      children.add(CheckRow(item: checks[index]));
    }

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

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    return Container(
      color: colors.background,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: SafeArea(
        top: false,
        child: PrimaryButton(
          label: label,
          icon: Icons.play_arrow_rounded,
          onPressed: () => showComingSoonSheet(context),
        ),
      ),
    );
  }
}
