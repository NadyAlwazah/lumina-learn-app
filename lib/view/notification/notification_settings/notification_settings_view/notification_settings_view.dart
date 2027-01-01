import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/security_option_row.dart';
import 'package:lumina/view/notification/notification_controller/notification_controller.dart';

class NotificationSettingsView extends StatelessWidget {
  const NotificationSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationController controller =
        Get.find<NotificationController>();
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.notification,
        titleStyle: Styles.textStylePlayfair(letterSpacing: -0.35),
        leadingPaddingLeft: AppPadding.defaultPaddingScreen.left,
      ),
      /////////////////////////////////////////
      body: Padding(
        padding: AppPadding.profileListPadding,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                constraints: BoxConstraints(minHeight: 414.h),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppSize.radius32),
                ),
                child: Padding(
                  padding: AppPadding.profileListPadding,
                  child: Column(
                    spacing: 16,
                    children: [
                      Obx(
                        () => SecurityOptionRow(
                          title: AppStrings.specialOffers,
                          value: controller.specialOffers.value,
                          showSwitch: true,
                          onChanged: (newValue) {
                            controller.specialOffers.value = newValue;
                          },
                        ),
                      ),
                      const Divider(color: AppColors.border, height: 1),
                      ///////////////////////////////////////////////////////////////////
                      Obx(
                        () => SecurityOptionRow(
                          title: AppStrings.sound,
                          value: controller.sound.value,
                          showSwitch: true,
                          onChanged: (newValue) {
                            controller.sound.value = newValue;
                          },
                        ),
                      ),
                      const Divider(color: AppColors.border, height: 1),
                      //////////////////////////////////////////////
                      Obx(
                        () => SecurityOptionRow(
                          title: AppStrings.vibrate,
                          value: controller.vibrate.value,
                          showSwitch: true,
                          onChanged: (newValue) {
                            controller.vibrate.value = newValue;
                          },
                        ),
                      ),
                      const Divider(color: AppColors.border, height: 1),
                      /////////////////////////////////////////////////
                      Obx(
                        () => SecurityOptionRow(
                          title: AppStrings.general,
                          value: controller.general.value,
                          showSwitch: true,
                          onChanged: (newValue) {
                            controller.general.value = newValue;
                          },
                        ),
                      ),
                      const Divider(color: AppColors.border, height: 1),
                      /////////////////////////////////////////////////////////////
                      Obx(
                        () => SecurityOptionRow(
                          title: AppStrings.promo,
                          value: controller.promo.value,
                          showSwitch: true,
                          onChanged: (newValue) {
                            controller.promo.value = newValue;
                          },
                        ),
                      ),
                      const Divider(color: AppColors.border, height: 1),
                      /////////////////////////////////////////////////
                      Obx(
                        () => SecurityOptionRow(
                          title: AppStrings.payment,
                          value: controller.payment.value,
                          showSwitch: true,
                          onChanged: (newValue) {
                            controller.payment.value = newValue;
                          },
                        ),
                      ),
                      const Divider(color: AppColors.border, height: 1),
                      ////////////////////////////////////////////
                      Obx(
                        () => SecurityOptionRow(
                          title: AppStrings.updates,
                          value: controller.updates.value,
                          showSwitch: true,
                          onChanged: (newValue) {
                            controller.updates.value = newValue;
                          },
                        ),
                      ),
                      const Divider(color: AppColors.border, height: 1),
                      ///////////////////////////////////////////
                      Obx(
                        () => SecurityOptionRow(
                          title: AppStrings.newService,
                          value: controller.newService.value,
                          showSwitch: true,
                          onChanged: (newValue) {
                            controller.newService.value = newValue;
                          },
                        ),
                      ),
                      /////////////////////////////////////////////////////////
                      const Divider(color: AppColors.border, height: 1),
                      ////////////////////////////////////////////////////////
                      Obx(
                        () => SecurityOptionRow(
                          title: AppStrings.newAvailable,
                          value: controller.newAvailable.value,
                          showSwitch: true,
                          onChanged: (newValue) {
                            controller.newAvailable.value = newValue;
                          },
                        ),
                      ),
                      AppGap.h12,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
