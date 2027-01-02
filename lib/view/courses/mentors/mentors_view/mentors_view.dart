import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/circle_icon.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/courses/mentors/controller/mentors_controller.dart';
import 'package:lumina/view/courses/mentors/mentors_view/widgets/mentors_view_body.dart';

class MentorsView extends GetView<MentorsController> {
  const MentorsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => PopScope(
        canPop: !controller.isSearching.value,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) controller.closeSearch();
        },
        child: Scaffold(
          appBar: CustomAppBar(
            onBackPressed: () => Navigator.maybePop(context),
            title: AppStrings.mentors,
            leadingPaddingLeft: 20,
            titleStyle: Styles.textStylePlayfair(fontSize: 24),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Obx(
                  () => controller.isSearching.value
                      ? CustomButton(
                          text:
                              '${controller.visibleMentors.length} ${AppStrings.available}',
                          onPressed: null,
                          isExpanded: false,
                          backgroundColor: AppColors.gradientMint,
                          textColor: AppColors.primary,
                          minHeight: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          textStyle: Styles.textStyleAlata(
                            color: AppColors.primary,
                          ),
                        )
                      : CircleIcon(
                          borderColor: AppColors.border,
                          onPressed: controller.openSearch,
                          child: Icon(Icons.search, size: AppSize.icon18),
                        ),
                ),
              ),
            ],
          ),
          body: const MentorsViewBody(),
        ),
      ),
    );
  }
}
