import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/add_new_card/new_card_controlller/add_new_card_controller.dart';
import 'package:lumina/view/add_new_card/new_card_widget/add_new_card/widget/card_preview.dart';
import 'package:lumina/view/add_new_card/new_card_widget/card_form_section.dart';

class AddNewCardView extends GetView<AddNewCardController> {
  const AddNewCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(leadingPaddingLeft: 20, title: 'Add New Card'),
      body: SingleChildScrollView(
        padding: AppPadding.defaultPaddingScreen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppGap.h12,
            const CardPreview(),
            AppGap.h16,

            const CardFormSection(),

            SizedBox(height: 30.h),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 12.h),
        decoration:const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: AppColors.textFieldColor, width: 1),
          ),
        ),
        child: SafeArea(
          top: false,
          child: CustomButton(
            text: 'Save Card',
            onPressed: controller.addNewCard,
            minHeight: 43,
            trailing: SvgPicture.asset(
              AppIcons.arrowIconSvg,
              width: 16.w,
              height: 16.h,
            ),
            trailingAtEnd: false,
          ),
        ),
      ),
    );
  }
}
