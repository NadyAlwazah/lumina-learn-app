import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_images.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/widgets/circle_icon.dart';

class ProfileAvatarWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final double? boxHeight;
  final double?boxWidth;
  final double containerRadius;
  final double photoRadius;
  final File? selectedImage;
  final LinearGradient?containerGradient;
  final bool isIcon;
  const ProfileAvatarWidget({super.key, this.onPressed, this.icon=Icons.camera_alt_outlined,required this.boxHeight,
  required this.boxWidth, this.containerRadius=100, 
  this.photoRadius=100, this.containerGradient,this.isIcon=true, this.selectedImage,});
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: boxWidth,height: boxHeight,
    child:Stack(
      children: [
        Container(padding:AppPadding.photoContainerPadding,
          decoration: BoxDecoration(gradient:containerGradient,
          borderRadius:BorderRadius.circular(containerRadius)),
          child: Container(padding:AppPadding.photoAvatarPadding,
            decoration:BoxDecoration(color:AppColors.white,borderRadius: BorderRadius.circular(containerRadius),
          ),width:boxWidth,height: boxHeight,
          child:ClipRRect(borderRadius:BorderRadius.circular(photoRadius),
          child:selectedImage != null
    ? Image.file(
        selectedImage!,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      )
    : Image.asset(
        AppImages.graphicDesignAdvanced,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),),),),
          isIcon?
          Positioned(right:12,bottom:0,
            child: SizedBox(height:AppSize.s34,width:AppSize.s34,child: 
            InkWell(onTap: onPressed,
              child: Container(decoration: BoxDecoration(color:AppColors.white,borderRadius:BorderRadius.circular(containerRadius)
              ),padding:AppPadding.photoAvatarPadding,
              child:CircleIcon( 
              gradient:containerGradient
              ,child:Center(child: Icon(icon,size:AppSize.s12,color: AppColors.white,)),),),
            ),
            )
          ):const SizedBox()
      ],
    ),);
  }
}