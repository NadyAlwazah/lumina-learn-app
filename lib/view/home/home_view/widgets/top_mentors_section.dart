import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/models/instructor_model.dart';
import 'package:lumina/view/home/home_view/widgets/section_header.dart';

import 'mentor_avatar.dart';

class TopMentorsSection extends StatelessWidget {
  const TopMentorsSection({
    super.key,
    required this.mentors,
    this.onMentorTap,
    this.onSeeAllTap,
  });

  final List<InstructorModel> mentors;
  final ValueChanged<InstructorModel>? onMentorTap;
  final VoidCallback? onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: AppStrings.topMentor, onSeeAllTap: onSeeAllTap),

        AppGap.h12,

        SizedBox(
          height: 99.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: mentors.length,
            separatorBuilder: (_, _) => SizedBox(width: AppSize.s20),
            itemBuilder: (context, index) {
              final mentor = mentors[index];

              return MentorAvatar(
                instructor: mentor,
                onTap: () => onMentorTap?.call(mentor),
              );
            },
          ),
        ),
      ],
    );
  }
}
