import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/circle_icon.dart';

enum SearchBarType { filter, search }

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
    this.type = SearchBarType.filter,
    this.controller,
    this.onChanged,
    this.onActionPressed,
  });

  final SearchBarType type;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    final bool isFilter = type == SearchBarType.filter;

    return Container(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        color: isFilter ? Colors.white : const Color(0xFFF1FFF8),
        borderRadius: BorderRadius.circular(AppSize.radius9999),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          if (isFilter)
            Padding(
              padding: EdgeInsets.only(left: AppSize.s20),
              child: SvgPicture.asset(AppIcons.searchSvg),
              // Icon(
              //   Icons.search,
              //   size: AppSize.icon24,
              //   color: AppColors.textPrimary,
              // ),
            ),

          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              maxLines: 1,
              textInputAction: TextInputAction.search,
              style: Styles.textStyleAlata(),
              decoration: InputDecoration(
                hintText: AppStrings.searchFor,
                hintStyle: Styles.textStyleAlata(),
                isCollapsed: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 12,
                ),
              ),
            ),
          ),

          CircleIcon(
            circleSize: 36,
            gradient: AppGradients.buttonGradient,
            iconColor: Colors.white,
            onPressed: onActionPressed,
            child: Icon(
              isFilter ? Icons.tune : Icons.search,
              size: AppSize.icon18,
            ),
          ),
        ],
      ),
    );
  }
}
