enum LessonStatus { completed, available, locked }

class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.minutes,
    this.status = LessonStatus.locked,
  });

  final String id;
  final String title;
  final int minutes;
  final LessonStatus status;
}

class CourseSection {
  const CourseSection({required this.title, required this.lessons});

  final String title;
  final List<Lesson> lessons;

  int get minutes => lessons.fold(0, (sum, l) => sum + l.minutes);
}
