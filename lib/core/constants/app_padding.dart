import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppPadding {
  AppPadding._();

  static EdgeInsets get defaultPaddingScreen =>
      EdgeInsets.symmetric(horizontal: 20.w);
  static EdgeInsets get bottomBarButton =>
      const EdgeInsets.all(20);
  static EdgeInsets get textFieldIconsPadding =>
      EdgeInsets.symmetric(horizontal: 12.w);
  static EdgeInsets get photoAvatarPadding=>
  const EdgeInsets.all(2);
  static EdgeInsets get photoContainerPadding=>
  const EdgeInsets.all(5);
   static EdgeInsets get contentPaddin =>
      EdgeInsets.symmetric(vertical: 21.h);
   static EdgeInsets get profileListPadding =>
      const EdgeInsets.only(top:20,left:20,right: 20,bottom:8);
}
