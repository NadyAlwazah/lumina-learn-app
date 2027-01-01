import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/circle_icon.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.userName, this.onNotificationTap});

  final String userName;
  final VoidCallback? onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${AppStrings.hi} $userName',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Styles.textStylePlayfair(fontSize: 24),
              ),
              AppGap.h4,
              Text(AppStrings.homeSubtitle, style: Styles.textStyleAlata()),
            ],
          ),
        ),

        AppGap.w12,

        CircleIcon(
          circleSize: 44,
          backgroundColor: Colors.white,
          borderColor: AppColors.primary,
          iconColor: AppColors.primary,
          onPressed: onNotificationTap,
          child: Icon(Icons.notifications_none, size: AppSize.icon18),
        ),
      ],
    );
  }
}
