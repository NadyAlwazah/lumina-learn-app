import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/view/lets_in/lets_in_controller/lets_in_controller.dart';
import 'package:lumina/view/lets_in/widget/lets_in_content.dart';
import 'package:lumina/view/lets_in/widget/lets_in_footer.dart';
import 'package:lumina/view/lets_in/widget/lets_in_header.dart';

class LetsInView extends GetView<LetsInController> {
  const LetsInView({super.key});

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: AppGradients.lightBackgroundGradient,
          ),
          child: SafeArea(
            child: Padding(
              padding: AppPadding.defaultPaddingScreen.copyWith(
                top: 20.h,
                bottom: 40.h,
              ),
              child: const Column(
                children: [
                  LetsInHeader(),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(child: LetsInContent()),
                    ),
                  ),
                  LetsInFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
