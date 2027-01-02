import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/view/profile/profile_widgets/profile_list.dart';

class ProfileOptions extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: 414.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSize.radius32),
      ),
      child: Column(
        children: [
          ProfileList(
            title: AppStrings.editeProfile,
            icon: AppIcons.person,
            onPressed: () {
              Get.toNamed(AppRoutes.kEditeProfile);
            },
          ),
          ProfileList(
            title: AppStrings.paymentOption,
            icon: AppIcons.paymentOption,
            onPressed: () {},
          ),
          ProfileList(
            title: AppStrings.notification,
            icon: AppIcons.notification,
            onPressed: () {
              Get.toNamed(AppRoutes.kNotificationSettings);
            },
          ),
          ProfileList(
            title: AppStrings.security,
            icon: AppIcons.security,
            onPressed: () {
              Get.toNamed(AppRoutes.kSecurity);
            },
          ),
          ProfileList(
            title: AppStrings.language,
            icon: AppIcons.language,
            onPressed: () {},
          ),
          ProfileList(
            title: AppStrings.darkMood,
            icon: AppIcons.darkMood,
            onPressed: () {},
          ),
          ProfileList(
            title: AppStrings.terms,
            icon: AppIcons.terms,
            onPressed: () {},
          ),
          ProfileList(
            title: AppStrings.help,
            icon: AppIcons.help,
            onPressed: () {},
          ),
          ProfileList(
            title: AppStrings.invint,
            icon: AppIcons.invint,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
