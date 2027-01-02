import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lumina/core/classes/validators.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_text_form_field.dart';
import 'package:lumina/view/edit_profile/edit_profile_widgets/gender_role_widget.dart';
import 'package:lumina/view/profile/profile_controller/profile_controller.dart';

class TextFormFieldContainer extends StatelessWidget {
   TextFormFieldContainer({super.key});
final ProfileController controller = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    return Container(width: double.infinity,
      constraints:BoxConstraints(minHeight:414.h),
      decoration:BoxDecoration(border:Border.all(color:AppColors.border),
      color:AppColors.white,borderRadius: BorderRadius.circular(AppSize.radius32),
      ),
      child: Padding(
        padding:AppPadding.profileListPadding,
        child: Form(
  key: controller.formKey,
       child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(AppStrings.fullName,
      style: Styles.textStyleAlata(fontSize: 14),),
           AppGap.h4,
             CustomTextFormField(style:Styles.textStyleAlata(
  fontSize: 15, color: AppColors.textPrimary),
  hintText:'', textInputType:TextInputType.text,validator:Validators.validateFullName,
    controller: controller.firstNameController,),
  ////////////////////////////////////////////////////////////////////
             AppGap.h12,
             Text(AppStrings.nickName,
      style: Styles.textStyleAlata(fontSize: 14),),
           AppGap.h4,
             CustomTextFormField(style:Styles.textStyleAlata(
              fontSize: 15,color: AppColors.textPrimary),controller: controller.lastNameController,
              hintText:'', textInputType:TextInputType.text,validator: Validators.validateFullName,),
  //////////////////////////////////////////////////////////////////////          
             AppGap.h12,
             Text(AppStrings.dateOfBirth,
      style: Styles.textStyleAlata(fontSize: 14),),
           AppGap.h4,
             CustomTextFormField(style: Styles.textStyleAlata(
              fontSize: 15,color: AppColors.textPrimary),
              controller: controller.birthDateController,
              hintText:'', textInputType:TextInputType.text,
             validator: (value)=>Validators.validateRequiredField(value, fieldName:AppStrings.dateOfBirth),
             prefixIcon:Padding(
               padding:AppPadding.textFieldIconsPadding,
               child: SvgPicture.asset(AppIcons.calender),
            ),),
  ////////////////////////////////////////////////////////////////////////          
            AppGap.h12,
             Text(AppStrings.email,
      style: Styles.textStyleAlata(fontSize: 14),),
           AppGap.h4,
             CustomTextFormField(style: Styles.textStyleAlata(
              fontSize: 15,color: AppColors.textPrimary),
              controller: controller.emailController,
              hintText:'', textInputType:TextInputType.text,
             validator:Validators.validateEmail,
             prefixIcon:Padding(padding:AppPadding.textFieldIconsPadding,
             child: SvgPicture.asset(AppIcons.messages),),),
/////////////////////////////////////////////////////////////////////////////
             AppGap.h12,
             Text(AppStrings.phoneNum,
      style: Styles.textStyleAlata(fontSize: 14),),
           AppGap.h4,
             CustomTextFormField(style: Styles.textStyleAlata(
              fontSize: 15,color: AppColors.textPrimary), controller: controller.phoneController,
              hintText:'', textInputType:TextInputType.number,
             validator:(value)=> Validators.validateRequiredField(value,fieldName:AppStrings.phoneNum),
             prefixIcon:Padding(padding:AppPadding.textFieldIconsPadding,
             child: SvgPicture.asset(AppIcons.phoneNumber),)),
             AppGap.h12,
////////////////////////////////////////////////////////////////////////
  GenderRoleWidget(controller:controller,)
          
          
          
          
          ],
        ),)
      ),);
  }
}