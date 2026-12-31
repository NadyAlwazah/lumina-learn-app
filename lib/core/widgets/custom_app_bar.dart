import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/styles.dart';

import 'circle_icon.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget> actions;

  final VoidCallback? onBackPressed;

  final Color? backgroundColor;
  final Color? titleColor;

  final double titleFontSize;
  final double toolbarHeight;

  final bool centerTitle;

  final TextStyle? titleStyle;
  final double leadingPaddingLeft;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions = const [],
    this.onBackPressed,
    this.backgroundColor,
    this.titleColor,
    this.titleFontSize = 28,
    this.toolbarHeight = kToolbarHeight,
    this.centerTitle = false,
    this.titleStyle,
    this.leadingPaddingLeft = 0,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: toolbarHeight.h,
      centerTitle: centerTitle,
      leadingWidth: leadingPaddingLeft != 0 ? null : 40.w,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leading: Padding(
        padding: EdgeInsets.only(left: leadingPaddingLeft),
        child: Center(
          child: CircleIcon(
            borderColor: AppColors.border,
            onPressed: onBackPressed ?? () => Get.back(),
            child: Icon(Icons.arrow_back, size: 16.sp),
          ),
        ),
      ),

      title: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          title,
          style:
              titleStyle ??
              Styles.textStylePlayfair(
                fontSize: titleFontSize,
                color: titleColor ?? Colors.black,
              ),
        ),
      ),

      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight.h);
}
