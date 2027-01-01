import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';

class CircleIcon extends StatelessWidget {
  final Widget child;
  final double circleSize;
  final Color backgroundColor;
  final Color iconColor;
  final Color? borderColor;
  final double borderWidth;
  final VoidCallback? onPressed;
  final Gradient? gradient;

  const CircleIcon({
    super.key,
    required this.child,
    this.circleSize = 40,
    this.backgroundColor = Colors.white,
    this.iconColor = AppColors.textPrimary,
    this.borderColor,
    this.borderWidth = 1,
    this.onPressed,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        width: circleSize.r,
        height: circleSize.r,
        decoration: BoxDecoration(
          color: gradient == null ? backgroundColor : null,
          gradient: gradient,
          shape: BoxShape.circle,
          border: borderColor != null
              ? Border.all(color: borderColor!, width: borderWidth.r)
              : null,
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Center(
            child: IconTheme.merge(
              data: IconThemeData(color: iconColor),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
