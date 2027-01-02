import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';

class SearchResultsHeader extends StatelessWidget {
  final String query;
  final String sortLabel;

  const SearchResultsHeader({
    super.key,
    required this.query,
    required this.sortLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${AppStrings.resultsFor} ',
                    style: Styles.textStyleAlata(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  TextSpan(
                    text: '“$query”',
                    style: Styles.textStyleAlata(color: AppColors.primary),
                  ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            sortLabel,
            style: Styles.textStyleAlata(color: AppColors.secondary),
          ),
        ],
      ),
    );
  }
}
