import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.number,
    required this.title,
    required this.minutes,
    this.durationColor = AppColors.primary,
  });

  final int number, minutes;
  final String title;
  final Color durationColor;

  @override
  Widget build(BuildContext context) {
    final index = number.toString().padLeft(2, '0');

    return Row(
      children: [
        Expanded(
          child: Text(
            '${AppStrings.section} $index — $title',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Styles.textStyleAlata(color: AppColors.textPrimary),
          ),
        ),
        AppGap.w8,
        Text(
          '$minutes ${AppStrings.mins}',
          style: Styles.textStyleSplineSansMonoNumbers(color: durationColor),
        ),
      ],
    );
  }
}
