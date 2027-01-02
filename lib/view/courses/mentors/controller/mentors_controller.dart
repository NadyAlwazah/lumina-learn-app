import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_images.dart';
import 'package:lumina/models/instructor_model.dart';

class MentorsController extends GetxController {
  final textController = TextEditingController();
  final isSearching = false.obs;
  final searchQuery = ''.obs;

  final mentors = <InstructorModel>[
    const InstructorModel(
      id: '1',
      name: 'William K. Olivas',
      jobTitle: '3D Design',
      avatarUrl: AppImages.mentor,
      rating: 4.9,
    ),
    const InstructorModel(
      id: '2',
      name: 'Donald S. Channel',
      jobTitle: 'Arts & Humanities',
      avatarUrl: '',
      rating: 4.8,
    ),
    const InstructorModel(
      id: '3',
      name: 'Elvira E. Limones',
      jobTitle: 'Personal Development',
      avatarUrl: '',
      rating: 4.7,
    ),
  ].obs;

  List<InstructorModel> get visibleMentors {
    if (!isSearching.value) return mentors.toList();

    final q = searchQuery.value.trim().toLowerCase();

    if (q.isEmpty) return mentors.toList();

    final results = mentors.where((mentor) {
      final searchableText = '${mentor.name} ${mentor.jobTitle} ${mentor.tag}'
          .toLowerCase();

      return searchableText.contains(q);
    }).toList();

    results.sort((a, b) => b.rating.compareTo(a.rating));

    return results;
  }

  void openSearch() => isSearching.value = true;

  void closeSearch() {
    textController.clear();
    searchQuery.value = '';
    isSearching.value = false;
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
