import 'package:flutter/material.dart';

enum CourseStatus { ongoing, completed }

class CourseModel {
  final int id;
  final String title;
  final String category;
  final String image;
  final double rating;
  final String duration;
  final int completedLessons;
  final int totalLessons;
  final CourseStatus status;

  final Color categoryColor;
  final Color categoryBackground;
  final List<Color> cardGradient;
  final Color progressColor;

  const CourseModel({
    required this.id,
    required this.title,
    required this.category,
    required this.image,
    required this.rating,
    required this.duration,
    required this.completedLessons,
    required this.totalLessons,
    required this.status,
    required this.categoryColor,
    required this.categoryBackground,
    required this.cardGradient,
    required this.progressColor,
  }) : assert(totalLessons > 0),
       assert(completedLessons >= 0),
       assert(completedLessons <= totalLessons);

  double get progress => completedLessons / totalLessons;

  bool get isCompleted => status == CourseStatus.completed;
}
