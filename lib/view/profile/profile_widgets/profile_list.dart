import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';

class ProfileList extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback onPressed;
  const ProfileList({
    super.key, required this.title, required this.onPressed, required this.icon, 
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:AppPadding.profileListPadding,
      child: InkWell(onTap:onPressed,
        child: Row(
          children: [SizedBox(height:AppSize.icon18,width:AppSize.icon18,child: SvgPicture.asset(icon,
          height:AppSize.s16,width:AppSize.s16,
          fit: BoxFit.contain,)),
          AppGap.w12,
          Text(title,style:Styles.textStyleAlata(fontSize:15,color:AppColors.textPrimary),
          ),const Spacer(),
        if (title ==AppStrings.language)
        Text(
          AppStrings.english,
          style:Styles.textStyleAlata(fontSize: 12,color: AppColors.secondary)
        ),
        AppGap.w4,
          Icon(Icons.arrow_forward_ios_outlined,size:AppSize.icon12)],
        ),
      ),
    ) ;
  }
}