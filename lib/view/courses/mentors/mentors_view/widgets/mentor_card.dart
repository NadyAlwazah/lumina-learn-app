import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/models/instructor_model.dart';
import 'package:lumina/view/courses/mentors/mentors_view/widgets/mentor_tile.dart';

class MentorCard extends StatelessWidget {
  const MentorCard({
    super.key,
    required this.mentor,
    required this.index,
    this.onTap,
  });

  final InstructorModel mentor;
  final int index;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius32);

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: BoxDecoration(
          gradient: AppGradients.cardGradientAt(index),
          borderRadius: radius,
          border: Border.all(color: AppColors.border),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.all(AppSize.s12),
            child: Row(
              children: [
                InstructorPhoto(imageUrl: mentor.avatarUrl),
                AppGap.w12,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mentor.name,
                        style: Styles.textStyleAlata(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      AppGap.h4,
                      Row(
                        children: [
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: index.isEven
                                    ? AppColors.gradientMint
                                    : AppColors.gradientBlue,
                                borderRadius: BorderRadius.circular(
                                  AppSize.radius9999,
                                ),
                              ),
                              child: Text(
                                mentor.jobTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Styles.textStyleAlata(
                                  color: index.isEven
                                      ? AppColors.primary
                                      : AppColors.secondary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          AppGap.w8,
                          Icon(
                            Icons.star,
                            size: AppSize.icon12,
                            color: AppColors.ratingColor,
                          ),
                          AppGap.w4,
                          Text(
                            mentor.rating.toStringAsFixed(1),
                            style: Styles.textStyleSplineSansMonoNumbers(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.primary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
