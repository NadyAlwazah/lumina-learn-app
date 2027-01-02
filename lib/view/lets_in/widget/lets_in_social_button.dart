import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/circle_icon.dart';

class LetsInSocialButton extends StatelessWidget {
  const LetsInSocialButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  final String text;
  final Widget icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.textFieldColor,
      shape: const StadiumBorder(side: BorderSide(color: AppColors.border)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onPressed,
        child: SizedBox(
          height: 58.h,
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleIcon(
                circleSize: 32,
                borderColor: AppColors.border,
                child: icon,
              ),
              AppGap.w12,
              Flexible(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Styles.textStyleAlata(color: AppColors.textPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
