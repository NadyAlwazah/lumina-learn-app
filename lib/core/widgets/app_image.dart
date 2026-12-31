import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';

/// صورة من رابط أو asset، مع بديل إذا فشل التحميل.
class AppImage extends StatelessWidget {
  const AppImage(this.source, {super.key, this.width, this.height});

  final String source;
  final double? width, height;

  @override
  Widget build(BuildContext context) {
    final ImageProvider provider = source.startsWith('http')
        ? NetworkImage(source)
        : AssetImage(source);

    return Image(
      image: provider,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        width: width,
        height: height,
        color: AppColors.gradientMint,
        child: const Icon(Icons.image_outlined, color: AppColors.primary),
      ),
    );
  }
}
