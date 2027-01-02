import 'package:flutter/material.dart';

abstract final class AppColors {
  // Primary brand color - Dark green
  static const Color primary = Color(0xFF005D42);

  // Secondary brand color - Blue
  static const Color secondary = Color(0xFF006399);

  // Main text color - Dark black
  static const Color textPrimary = Color(0xFF1A1C1C);

  // Secondary text color - Dark gray
  static const Color textSecondary = Color(0xFF3E4943);

  // Pure white color
  static const Color white = Color(0xFFFFFFFF);

  // Border color - Light mint
  static const Color border = Color(0xFFC7DDD2);

  // Light mint color - Gradient
  static const Color gradientMint = Color(0xFFD7F9E9);

  // Light blue color - Gradient
  static const Color gradientBlue = Color(0xFFDFF0FF);

  // Light green color - Gradient
  static const Color gradientLightGreen = Color(0xFFE8FCD9);

  static const Color gradientCyan = Color(0xFFD5F5FA);

  // Rating color - Orange
  static const Color ratingColor = Color(0xFFD98A15);
  static const Color ratingBackgroundColor = Color(0xFFFEF3DC);

  static const Color textFieldColor = Color(0xFFEDF7F3);
}

// Gradient Definitions
abstract final class AppGradients {
  // Light background gradient
  static const LinearGradient lightBackgroundGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: [0.0, 0.5, 1.0],
    colors: [AppColors.gradientBlue, AppColors.white, AppColors.gradientMint],
  );

  // Dark background gradient
  static const LinearGradient darkBackgroundGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: [0.0, 0.5, 1.0],
    colors: [AppColors.secondary, AppColors.secondary, AppColors.primary],
  );

  // All category screen background gradient
  static const LinearGradient allCategoryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: [0.0, 0.5, 1.0],
    colors: [AppColors.gradientMint, AppColors.white, AppColors.gradientBlue],
  );

  // Button gradient
  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: [0.0, 1.0],
    colors: [AppColors.primary, AppColors.secondary],
  );

  // Rating Card gradient
  static const LinearGradient ratingCardGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: [0.0, 1.0],
    colors: [AppColors.white, AppColors.gradientMint],
  );

  // tag Gradient
  static const LinearGradient tagGradient = LinearGradient(
    colors: [AppColors.gradientMint, AppColors.gradientBlue],
  );
  // card Gradient
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.6, 1.0],
    colors: [AppColors.white, AppColors.white, AppColors.gradientBlue],
  );

  //Profile photo&Info container backgroundcolor
  static const LinearGradient profileContainer = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.5, 1.0],
    colors: [AppColors.white, AppColors.gradientMint, AppColors.gradientBlue],
  );

  // Popular Course Card Gradients
  static const List<LinearGradient> popularCourseGradients = [
    LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.white, AppColors.gradientMint],
    ),
    LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.white, AppColors.gradientBlue],
    ),
    LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.white, AppColors.gradientLightGreen],
    ),
    LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.white, AppColors.gradientCyan],
    ),
  ];

  static LinearGradient cardGradientAt(int index) {
    return popularCourseGradients[index % popularCourseGradients.length];
  }
}
