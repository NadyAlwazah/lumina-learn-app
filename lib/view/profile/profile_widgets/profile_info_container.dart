
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/profile_avatar_widget.dart';
import 'package:lumina/view/profile/profile_controller/profile_controller.dart';

class ProfileInfoContainer extends StatelessWidget {
  const ProfileInfoContainer({
    super.key,
    required this.controller, required this.isProfile,
  });

  final ProfileController controller;
  final bool isProfile;

  @override
  Widget build(BuildContext context) {
    return Container(width:double.infinity,constraints: BoxConstraints(minHeight:290.h),
    padding:AppPadding.contentPaddin,
    decoration: BoxDecoration(border: Border.all(color:AppColors.border),
      gradient:AppGradients.profileContainer,borderRadius: BorderRadius.circular(AppSize.radius32)),
    child:Column(children: [
      Center(child:Obx(
  () => 
      ProfileAvatarWidget(boxHeight:140,boxWidth:140,containerGradient:AppGradients.buttonGradient,
       selectedImage: controller.selectedImage.value,
    onPressed:controller.pickImage,),)),
    AppGap.h8,
    Obx(() => Column(
      children: [
          Text(controller.userName.value.isEmpty
          ? AppStrings.userName
          : controller.userName.value,
          style:Styles.textStylePlayfairNumbers(color:AppColors.textPrimary),), 
          AppGap.h8, 
          isProfile? 
           Text(controller.userEmail.value.isEmpty
           ?AppStrings.userEmail
           :controller.userEmail.value,
           style:Styles.textStyleAlata(fontSize: 12) ,):
           Text(AppStrings.updateDetails,style:Styles.textStyleAlata(fontSize: 12),)
      ],
    
    )
    )]
            ));
  }
}
