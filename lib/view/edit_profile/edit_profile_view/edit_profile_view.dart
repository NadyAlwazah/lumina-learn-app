import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/edit_profile/edit_profile_widgets/text_form_field_container.dart';
import 'package:lumina/view/profile/profile_controller/profile_controller.dart';
import 'package:lumina/view/profile/profile_widgets/profile_info_container.dart';

class EditProfileView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.find<ProfileController>();
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.editProfile,
        titleStyle: Styles.textStylePlayfair(letterSpacing: -0.35),
        leadingPaddingLeft: AppPadding.defaultPaddingScreen.left,
      ),
      body: Padding(
        padding: AppPadding.defaultPaddingScreen,
        child: SingleChildScrollView(
          child: Column(
            children: [
              ProfileInfoContainer(controller: controller, isProfile: false),
              AppGap.h20,
              TextFormFieldContainer(),
              AppGap.h32,
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: AppPadding.defaultPaddingScreen,
        child: CustomButton(
          text: 'Update',
          onPressed: controller.updateProfile,
          isExpanded: true,
          trailing: const Icon(Icons.arrow_forward, color: AppColors.white),
        ),
      ),
    );
  }
}
