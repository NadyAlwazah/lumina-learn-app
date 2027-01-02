import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/widgets/custom_image.dart';
import 'package:lumina/core/widgets/rating_badge.dart';

class StudentReviewCard extends StatelessWidget {
  const StudentReviewCard({
    super.key,
    required this.avatar,
    required this.name,
    required this.date,
    required this.comment,
    required this.rating,
    this.backgroundColor = AppColors.white,
    this.borderColor = AppColors.border,
    this.nameColor = AppColors.textPrimary,
    this.dateColor = AppColors.textSecondary,
    this.commentColor = AppColors.textSecondary,
    this.ratingColor = AppColors.ratingColor,
    this.ratingBackgroundColor = AppColors.ratingBackgroundColor,
    this.ratingTextColor = AppColors.textPrimary,
    this.onTap,
  });

  final String avatar, name, date, comment;
  final double rating;
  final Color backgroundColor, borderColor, nameColor, dateColor, commentColor;
  final Color ratingColor, ratingBackgroundColor, ratingTextColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius30);

    return Material(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: borderColor),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipOval(child: CustomImage(avatar, width: 40.r, height: 40.r)),
                  AppGap.w8,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name, style: Styles.textStyleAlata(color: nameColor)),
                        Text(date, style: Styles.textStyleAlata(fontSize: 12, color: dateColor)),
                      ],
                    ),
                  ),
                  AppGap.w8,
                  RatingBadge(
                    rating: rating,
                    color: ratingColor,
                    backgroundColor: ratingBackgroundColor,
                    textColor: ratingTextColor,
                  ),
                ],
              ),
              AppGap.h8,
              Text(comment, style: Styles.textStyleAlata(color: commentColor)),
            ],
          ),
        ),
      ),
    );
  }
}
