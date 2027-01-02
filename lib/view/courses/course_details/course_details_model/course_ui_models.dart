import 'package:flutter/widgets.dart';

/// مؤقتة لحد ما نربطها بـ ReviewModel.
class ReviewUi {
  const ReviewUi({required this.name, required this.date, required this.comment, required this.rating, required this.avatar});
  final String name, date, comment, avatar;
  final double rating;
}

class CourseFeature {
  const CourseFeature({required this.icon, required this.label, required this.color, required this.background});
  final IconData icon;
  final String label;
  final Color color, background;
}
