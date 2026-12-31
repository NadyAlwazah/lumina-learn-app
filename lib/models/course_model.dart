// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:lumina/models/instructor_model.dart';
import 'package:lumina/models/review_model.dart';

class CourseModel extends Equatable {
  final String id;
  final String title;
  final String category;
  final String imageUrl;
  final String? previewVideoUrl;
  final double price;
  final double? oldPrice;
  final double rating;
  final int studentsCount;
  final bool isBookmarked;
  final int lessonsCount;
  final int hours;
  final String description;
  final InstructorModel? instructor;
  final int critiquesCount;
  final bool allDevices;
  final bool hasCertificate;
  final List<ReviewModel> reviews;

  const CourseModel({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.price,
    this.previewVideoUrl,
    this.oldPrice,
    this.rating = 0,
    this.studentsCount = 0,
    this.isBookmarked = false,
    this.lessonsCount = 0,
    this.hours = 0,
    this.description = '',
    this.instructor,
    this.critiquesCount = 0,
    this.allDevices = false,
    this.hasCertificate = false,
    this.reviews = const [],
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'].toString(),
      title: json['title'] as String? ?? '',
      category: json['category'] as String? ?? '',
      imageUrl: json['image_url'] as String? ?? '',
      previewVideoUrl: json['preview_video_url'] as String?,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      oldPrice: (json['old_price'] as num?)?.toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      studentsCount: json['students_count'] as int? ?? 0,
      isBookmarked: json['is_bookmarked'] as bool? ?? false,
      lessonsCount: json['lessons_count'] as int? ?? 0,
      hours: json['hours'] as int? ?? 0,
      description: json['description'] as String? ?? '',
      instructor: json['instructor'] == null
          ? null
          : InstructorModel.fromJson(
              json['instructor'] as Map<String, dynamic>,
            ),
      critiquesCount: json['critiques_count'] as int? ?? 0,
      allDevices: json['all_devices'] as bool? ?? false,
      hasCertificate: json['has_certificate'] as bool? ?? false,
      reviews: (json['reviews'] as List<dynamic>? ?? [])
          .map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'category': category,
    'image_url': imageUrl,
    'preview_video_url': previewVideoUrl,
    'price': price,
    'old_price': oldPrice,
    'rating': rating,
    'students_count': studentsCount,
    'is_bookmarked': isBookmarked,
    'lessons_count': lessonsCount,
    'hours': hours,
    'description': description,
    'instructor': instructor?.toJson(),
    'critiques_count': critiquesCount,
    'all_devices': allDevices,
    'has_certificate': hasCertificate,
    'reviews': reviews.map((e) => e.toJson()).toList(),
  };

  CourseModel copyWith({bool? isBookmarked}) => CourseModel(
    id: id,
    title: title,
    category: category,
    imageUrl: imageUrl,
    previewVideoUrl: previewVideoUrl,
    price: price,
    oldPrice: oldPrice,
    rating: rating,
    studentsCount: studentsCount,
    isBookmarked: isBookmarked ?? this.isBookmarked,
    lessonsCount: lessonsCount,
    hours: hours,
    description: description,
    instructor: instructor,
    critiquesCount: critiquesCount,
    allDevices: allDevices,
    hasCertificate: hasCertificate,
    reviews: reviews,
  );

  @override
  List<Object?> get props => [
    id,
    title,
    category,
    imageUrl,
    previewVideoUrl,
    price,
    oldPrice,
    rating,
    studentsCount,
    isBookmarked,
    lessonsCount,
    hours,
    description,
    instructor,
    critiquesCount,
    allDevices,
    hasCertificate,
    reviews,
  ];


}
