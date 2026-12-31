import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';

class CourseHeaderImage extends StatelessWidget {
  const CourseHeaderImage({super.key, required this.image, required this.height});

  /// رابط http أو مسار asset.
  final String image;
  final double height;

  @override
  Widget build(BuildContext context) {
    final provider = image.startsWith('http')
        ? NetworkImage(image)
        : AssetImage(image) as ImageProvider;

    return Image(
      image: provider,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(height: height, color: AppColors.gradientMint),
    );
  }
}
