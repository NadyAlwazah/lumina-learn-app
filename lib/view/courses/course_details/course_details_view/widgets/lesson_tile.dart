import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/widgets/app_segmented_tab_bar/circle_icon_button.dart';
import 'package:lumina/view/courses/course_details/course_section_model.dart';


/// شكل كل حالة بمكان واحد. لإضافة حالة جديدة: زيدها على LessonStatus
/// وضيف case هون، والمترجم بيذكرك إذا نسيت.
class LessonTileStyle {
  const LessonTileStyle({
    required this.background,
    required this.numberColor,
    required this.icon,
    this.actionColor = AppColors.white,
    this.actionGradient = AppGradients.buttonGradient,
  });

  final Color background, numberColor, actionColor;
  final IconData icon;
  final Gradient? actionGradient;

  factory LessonTileStyle.of(LessonStatus status) => switch (status) {
    LessonStatus.completed => const LessonTileStyle(
      background: AppColors.gradientMint,
      numberColor: AppColors.primary,
      icon: Icons.play_arrow_rounded,
    ),
    LessonStatus.available => const LessonTileStyle(
      background: AppColors.gradientBlue,
      numberColor: AppColors.secondary,
      icon: Icons.play_arrow_rounded,
    ),
    LessonStatus.locked => const LessonTileStyle(
      background: AppColors.textFieldColor,
      numberColor: AppColors.textSecondary,
      icon: Icons.lock_outline,
      actionColor: AppColors.border,
      actionGradient: null,
    ),
  };
}

class LessonTile extends StatelessWidget {
  const LessonTile({
    super.key,
    required this.number,
    required this.title,
    required this.minutes,
    required this.style,
    this.onTap,
  });

  final int number, minutes;
  final String title;
  final LessonTileStyle style;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius9999);
    final locked = style.actionGradient == null;

    return Material(
      type: MaterialType.transparency,
      child: Ink(
        decoration: BoxDecoration(
          color: style.background.withValues(alpha: 0.8),
          borderRadius: radius,
          border: Border.all(color: AppColors.border),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(AppSize.s12),
            child: Row(
              children: [
                Container(
                  width: 36.r,
                  height: 36.r,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    number.toString().padLeft(2, '0'),
                    style: Styles.textStyleSplineSansMonoNumbers(
                      fontSize: 13,
                      color: style.numberColor,
                    ),
                  ),
                ),
                AppGap.w12,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Styles.textStyleAlata(color: AppColors.textPrimary),
                      ),
                      Text(
                        '$minutes ${AppStrings.mins}',
                        style: Styles.textStyleSplineSansMonoNumbers(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                AppGap.w8,
                CircleIconButton(
                  size: 36,
                  icon: style.icon,
                  gradient: style.actionGradient,
                  backgroundColor: style.actionColor,
                  iconColor: locked ? AppColors.textSecondary : AppColors.white,
                  onTap: onTap,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
