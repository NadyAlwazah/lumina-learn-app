import 'package:flutter/material.dart';
import 'package:lumina/models/course_model.dart';
import 'package:lumina/view/courses/popular_courses/popular_courses_view/widgets/popular_course_card.dart';

class PopularCourseList extends StatelessWidget {
  const PopularCourseList({
    super.key,
    required this.courses,
    this.onCourseTap,
    this.onBookmarkTap,
  });

  final List<CourseModel> courses;
  final ValueChanged<CourseModel>? onCourseTap;
  final ValueChanged<CourseModel>? onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: PopularCourseCard(
            course: course,
            index: index,
            onTap: () => onCourseTap?.call(course),
            onBookmarkTap: () => onBookmarkTap?.call(course),
          ),
        );
      },
    );
  }
}
