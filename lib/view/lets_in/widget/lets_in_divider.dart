import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';

class LetsInDivider extends StatelessWidget {
  const LetsInDivider({super.key});

  @override
  Widget build(BuildContext context) {
    const line = Expanded(child: Divider(color: AppColors.border));

    return Row(
      children: [
        line,
        AppGap.w12,
        Text(AppStrings.or, style: Styles.textStyleAlata(fontSize: 13)),
        AppGap.w12,
        line,
      ],
    );
  }
}
