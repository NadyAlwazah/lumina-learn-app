import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_search_bar.dart';
import 'package:lumina/core/widgets/search_results_header.dart';
import 'package:lumina/view/courses/mentors/controller/mentors_controller.dart';
import 'package:lumina/view/courses/mentors/mentors_view/widgets/mentor_card.dart';
import 'package:lumina/view/courses/mentors/mentors_view/widgets/mentor_tile.dart';

class MentorsViewBody extends GetView<MentorsController> {
  const MentorsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.defaultPaddingScreen,
      child: CustomScrollView(
        slivers: [
          Obx(
            () => SliverToBoxAdapter(
              child: controller.isSearching.value
                  ? Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: CustomSearchBar(
                        controller: controller.textController,
                        onChanged: (v) => controller.searchQuery.value = v,
                        onActionPressed: () {},
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ),

          Obx(() {
            final query = controller.searchQuery.value;
            return SliverToBoxAdapter(
              child: controller.isSearching.value && query.isNotEmpty
                  ? SearchResultsHeader(
                      query: query,
                      sortLabel: AppStrings.topRated,
                    )
                  : const SizedBox.shrink(),
            );
          }),

          Obx(() {
            final list = controller.visibleMentors;
            final searching = controller.isSearching.value;

            if (list.isEmpty) {
              return SliverToBoxAdapter(
                child: Center(
                  child: Text(
                    AppStrings.noMentorsFound,
                    style: Styles.textStyleAlata(),
                  ),
                ),
              );
            }

            return SliverList.separated(
              itemCount: list.length,
              separatorBuilder: (_, _) => searching
                  ? const SizedBox(height: 12)
                  : const Divider(height: 1, color: AppColors.border),
              itemBuilder: (_, i) => searching
                  ? MentorCard(mentor: list[i], index: i, onTap: () {})
                  : MentorTile(mentor: list[i], onTap: () {}),
            );
          }),
        ],
      ),
    );
  }
}
