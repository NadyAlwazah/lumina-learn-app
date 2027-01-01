import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/security/security_widget/security_options_container.dart';

class SecurityView extends StatelessWidget {
  const SecurityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:const CustomAppBar(leadingPaddingLeft: 20, title: 'Security'),
      body: SingleChildScrollView(
        padding: AppPadding.defaultPaddingScreen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppGap.h16,

            const SecurityOptionsContainer(),
            AppGap.h20,
            CustomButton(
            text:AppStrings.changePin ,
            onPressed: (){},
            minHeight: 43,
            textColor: AppColors.textPrimary,
            backgroundColor: AppColors.border,
            loaderRadius: 999,

          ),
          AppGap.h16,
          CustomButton(
            text:AppStrings.changePassWord ,
            onPressed: (){},
            minHeight: 43,
           
            backgroundColor: AppColors.primary,
            loaderRadius: 999,
            textStyle: Styles.textStyleAlata(color:AppColors.white,),
 trailing: SvgPicture.asset(
              AppIcons.arrowIconSvg,
              width: 16.w,
              height: 16.h,
            ),
            trailingAtEnd: false,
          ),

          ],
        ),
      ),
    );
  }
}