import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/widgets/app_loader.dart';
import 'package:lumina/core/widgets/custom_botton/button_content.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isExpanded;
  final Widget? trailing;
  final bool trailingAtEnd;
  final TextAlign textAlign;
  final EdgeInsetsGeometry? padding;
  final double loaderRadius;
  final Color loaderColor;
  final bool trailingAtStart;
  final double trailingSpacing;
  final Color? backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final double borderWidth;
  final double? minHeight;
  final TextStyle? textStyle;
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isExpanded = true,
    this.trailing,
    this.trailingAtEnd = false,
    this.textAlign = TextAlign.center,
    this.padding,
    this.loaderRadius = 10,
    this.loaderColor = Colors.white,
    this.trailingAtStart = false,
    this.trailingSpacing = 8,
    this.backgroundColor,
    this.textColor = Colors.white,
    this.borderColor,
    this.borderWidth = 1,
    this.minHeight,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius9999);
    final isEnabled = onPressed != null && !isLoading;

    return Material(
      type: MaterialType.transparency,
      child: Ink(
        width: isExpanded ? double.infinity : null,

        decoration: BoxDecoration(
          borderRadius: radius,

          color: backgroundColor,

          gradient: backgroundColor == null
              ? AppGradients.buttonGradient
              : null,

          border: borderColor != null
              ? Border.all(color: borderColor!, width: borderWidth)
              : null,
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: isEnabled ? onPressed : null,
          child: Container(
            constraints: BoxConstraints(
              minHeight: (minHeight ?? 42).h,
              minWidth: 18.r,
            ),
            padding:
                padding ??
                EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: IconTheme.merge(
              data: IconThemeData(color: textColor, size: AppSize.icon16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Visibility(
                    visible: !isLoading,
                    maintainSize: true,
                    maintainAnimation: true,
                    maintainState: true,
                    child: ButtonContent(
                      text: text,
                      trailing: trailing,
                      trailingAtStart: trailingAtStart,
                      trailingAtEnd: trailingAtEnd,
                      trailingSpacing: trailingSpacing,
                      isExpanded: isExpanded,
                      textAlign: textAlign,
                      textColor: textColor,
                      textStyle: textStyle,
                    ),
                  ),
                  if (isLoading)
                    AppLoader(radius: loaderRadius.r, color: loaderColor),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
