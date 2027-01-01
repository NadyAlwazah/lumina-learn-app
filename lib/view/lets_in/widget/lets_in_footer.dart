import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/view/lets_in/lets_in_controller/lets_in_controller.dart';

class LetsInFooter extends GetView<LetsInController> {
  const LetsInFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        Text(AppStrings.noAccount, style: Styles.textStyleAlata()),
        AppGap.w8,
        GestureDetector(
          onTap: controller.signUp,
          child: Text(
            AppStrings.signUp,
            style: Styles.textStyleAlata(color: AppColors.primary).copyWith(
              decoration: TextDecoration.underline,
              decorationColor: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
