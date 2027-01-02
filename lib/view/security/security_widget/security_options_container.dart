import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/widgets/security_option_row.dart';
import 'package:lumina/view/security/security_controller/security_controller.dart';
class SecurityOptionsContainer extends GetView<SecurityController> {
  const SecurityOptionsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        children: [
          Obx(
            () => SecurityOptionRow(
              title: AppStrings.rememberMe,
              value: controller.rememberMe.value,
              onChanged: controller.toggleRememberMe,
            ),
          ),
           AppGap.h16,
           // not responsive 
          Divider(color: AppColors.border,height: 1,),
          AppGap.h16,
          Obx(
            () => SecurityOptionRow(
              title: AppStrings.biometric,
              value: controller.biometricId.value,
              onChanged: controller.toggleBiometricId,
            ),
          ),
           AppGap.h16,
             Divider(color: AppColors.border,height: 1,),
              AppGap.h16,
          Obx(
            () => SecurityOptionRow(
              title: AppStrings.faceId,
              value: controller.faceId.value,
              onChanged: controller.toggleFaceId,
            ),
          ), AppGap.h16,
             Divider(color: AppColors.border,height: 1,),
              AppGap.h16,
        
          SecurityOptionRow(
  title: AppStrings.googleAuth,
  value: false,
  onChanged: (_) {},
  showSwitch: false,
  trailingSvg: AppIcons.arrowForwardSvg,
),
        ],
      ),
    );
  }
}