import 'package:flutter/material.dart';

import '../models/check_item.dart';
import '../theme/app_colors.dart';

/// شريط تقدم مقسّم: مقطع لكل اختبار، لونه حسب حالته.
class SegmentedProgressBar extends StatelessWidget {
  const SegmentedProgressBar({
    super.key,
    required this.statuses,
    this.height = 8,
  });

  final List<CheckStatus> statuses;
  final double height;

  Color _colorFor(CheckStatus status, AppColors colors) {
    switch (status) {
      case CheckStatus.passed:
        return colors.progressPassed;
      case CheckStatus.failed:
        return colors.progressFailed;
      case CheckStatus.notTested:
        return colors.progressPending;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    final List<Widget> segments = <Widget>[];
    for (int index = 0; index < statuses.length; index++) {
      if (index > 0) {
        segments.add(const SizedBox(width: 4));
      }
      segments.add(
        Expanded(
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: _colorFor(statuses[index], colors),
              borderRadius: BorderRadius.circular(height / 2),
            ),
          ),
        ),
      );
    }
    return Row(children: segments);
  }
}
