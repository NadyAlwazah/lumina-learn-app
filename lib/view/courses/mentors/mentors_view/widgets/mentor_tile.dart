import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/models/instructor_model.dart';

class MentorTile extends StatelessWidget {
  const MentorTile({super.key, required this.mentor, this.onTap});

  final InstructorModel mentor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            InstructorPhoto(imageUrl: mentor.avatarUrl),

            AppGap.w12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mentor.name,
                    style: Styles.textStyleAlata(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  AppGap.h4,
                  Text(
                    mentor.jobTitle,
                    style: Styles.textStyleAlata(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

class InstructorPhoto extends StatelessWidget {
  const InstructorPhoto({super.key, required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    const fallback = ColoredBox(
      color: Color(0xFFEEEEEE),
      child: Icon(Icons.person_outline),
    );

    return ClipOval(
      child: SizedBox.square(
        dimension: 56.r,
        child: imageUrl.isEmpty
            ? fallback
            : Image(
                image: imageUrl.startsWith('http')
                    ? NetworkImage(imageUrl)
                    : AssetImage(imageUrl) as ImageProvider,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => fallback,
              ),
      ),
    );
  }
}
