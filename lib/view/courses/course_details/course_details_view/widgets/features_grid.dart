import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/view/courses/course_details/course_details_model/course_ui_models.dart';

class FeaturesGrid extends StatelessWidget {
  const FeaturesGrid({super.key, required this.features});

  final List<CourseFeature> features;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 520 ? 4 : 2;
        final spacing = AppSize.s8;
        final width = (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final feature in features)
              SizedBox(width: width, child: _FeatureTile(feature)),
          ],
        );
      },
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile(this.feature);

  final CourseFeature feature;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSize.s12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSize.radius30),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16.r,
            backgroundColor: feature.background,
            child: Icon(feature.icon, size: AppSize.icon16, color: feature.color),
          ),
          AppGap.w8,
          Expanded(
            child: Text(feature.label, style: Styles.textStyleAlata(fontSize: 12, color: AppColors.textPrimary)),
          ),
        ],
      ),
    );
  }
}
