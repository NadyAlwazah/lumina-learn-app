import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/view/payment_options/payment_option_controller/payment_options_controller.dart';
// عدّل المسار حسب مكان الملف عندك
import 'circle_icon.dart';

class PaymentOptionsTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? icon;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final TextStyle? subTitleStyle;
  /// true: صفحة الـ options وبتظهر شارة Connected
  /// false: أي صفحة تانية وبيظهر الـ trailing
  final bool isOptionsScreen;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// رقم العنصر بصفحة الاختيار. بصفحة الـ options لا تمرره
  final int? index;

  const PaymentOptionsTile({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconColor,
    this.iconBackgroundColor,
    this.isOptionsScreen = false,
    this.trailing,
    this.onTap,
    this.index, this.subTitleStyle,
  });

  
  
   

  @override
  Widget build(BuildContext context) {
    // بدون index (صفحة الـ options) ما في داعي للـ controller
    final PaymentMethodController? controller =
        index == null ? null : Get.find<PaymentMethodController>();

    // ObxValue: حالة الضغط reactive بدون setState
    return ObxValue<RxBool>(
      (isPressed) {
        final bool isSelected =
            controller != null && controller.selectedIndex.value == index;
        return _buildCard(isSelected, isPressed);
      },
      false.obs,
    );
  }

  void _handleTap() {
    if (index != null) {
      Get.find<PaymentMethodController>().select(index!);
    }
    onTap?.call();
  }

  Widget _buildCard(bool isSelected, RxBool isPressed) {
    final bool isActive = isPressed.value || isSelected;
final radius = BorderRadius.circular(32.r);
    return Material(
  color: Colors.transparent,
  child: Ink(
    decoration: BoxDecoration(
      // هون لون الكونتينر من جوا
      color: isActive ? null : AppColors.white,
      gradient: isActive ? AppGradients.profileContainer : null,
      borderRadius: radius,
      border: Border.all(
        color: isActive ? AppColors.primary : AppColors.border,
        width: isActive ? 1.5.r : 1.r,
      ),
    ),
    child: InkWell(
      borderRadius: radius,
      onTap: _handleTap,
      onHighlightChanged: (value) => isPressed.value = value,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            CircleIcon(
              backgroundColor: iconBackgroundColor ?? AppColors.gradientBlue,
              iconColor: iconColor ?? AppColors.textPrimary,
              child: SizedBox.square(
                dimension: 20.r,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: icon ?? const Icon(Icons.payment),
                ),
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Styles.textStyleAlata(color: AppColors.textPrimary),
                  ),
                  if (subtitle != null) Text(subtitle!, style: subTitleStyle),
                ],
              ),
            ),
            if (isOptionsScreen) ...[
              SizedBox(width: 8.w),
              _buildConnectedBadge(),
            ] else if (trailing != null) ...[
              SizedBox(width: 8.w),
              trailing!,
            ],
          ],
        ),
      ),
    ),
  ),
);
  }

  Widget _buildConnectedBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color:AppColors.gradientMint,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        'Connected',
        style:Styles.textStyleAlata(color: AppColors.primary,fontSize: 12)
      ),
    );
  }
}