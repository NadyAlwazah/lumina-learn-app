import 'package:equatable/equatable.dart';

class InstructorModel extends Equatable {
  final String id;
  final String name;
  final String jobTitle;
  final String avatarUrl;
  final int coursesCount;

  const InstructorModel({
    required this.id,
    required this.name,
    required this.jobTitle,
    required this.avatarUrl,
    this.coursesCount = 0,
  });

  factory InstructorModel.fromJson(Map<String, dynamic> json) {
    return InstructorModel(
      id: json['id'].toString(),
      name: json['name'] as String? ?? '',
      jobTitle: json['job_title'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String? ?? '',
      coursesCount: json['courses_count'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'job_title': jobTitle,
    'avatar_url': avatarUrl,
    'courses_count': coursesCount,
  };

  @override
  List<Object?> get props => [id, name, jobTitle, avatarUrl, coursesCount];
}
