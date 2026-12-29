import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/styles.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          'Project Initialized Successfully',
          textAlign: TextAlign.center,
          style: Styles.textStylePlayfair(color: AppColors.primary),
        ),
      ),
    );
  }
}
