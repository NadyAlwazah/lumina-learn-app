import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/lesson_tile.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/section_header.dart';
import 'package:lumina/view/courses/course_details/course_section_model.dart';

class CurriculumList extends StatelessWidget {
  const CurriculumList({super.key, required this.sections, required this.onLessonTap});

  final List<CourseSection> sections;
  final ValueChanged<Lesson> onLessonTap;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    var lessonNumber = 0; // ترقيم متسلسل عبر كل الأقسام

    for (var i = 0; i < sections.length; i++) {
      final section = sections[i];
      if (i > 0) children.add(AppGap.h16);
      children.add(SectionHeader(
        number: i + 1,
        title: section.title,
        minutes: section.minutes,
        durationColor: i.isEven ? AppColors.primary : AppColors.secondary,
      ));
      for (final lesson in section.lessons) {
        children.add(AppGap.h8);
        children.add(LessonTile(
          number: ++lessonNumber,
          title: lesson.title,
          minutes: lesson.minutes,
          style: LessonTileStyle.of(lesson.status),
          onTap: () => onLessonTap(lesson),
        ));
      }
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
  }
}
