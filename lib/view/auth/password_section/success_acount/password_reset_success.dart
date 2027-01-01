import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';

class PasswordResetSuccessView extends StatefulWidget {
  final String homeRoute;

  const PasswordResetSuccessView({super.key, required this.homeRoute});

  @override
  State<PasswordResetSuccessView> createState() =>
      _PasswordResetSuccessViewState();
}

class _PasswordResetSuccessViewState extends State<PasswordResetSuccessView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progressController;

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _progressController.addStatusListener(_onProgressCompleted);

    // Start loading as soon as the screen opens.
    _progressController.forward();
  }

  void _onProgressCompleted(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      Get.offAllNamed(widget.homeRoute);
    }
  }

  @override
  void dispose() {
    _progressController.removeStatusListener(_onProgressCompleted);

    _progressController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,

      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: AppGradients.darkBackgroundGradient,
          // gradient: LinearGradient(
          //   begin: Alignment.centerLeft,
          //   end: Alignment.centerRight,
          //   colors: [AppColors.secondary, AppColors.primary],
          // ),
        ),

        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),

              child: _buildSuccessCard(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessCard() {
    return Container(
      width: double.infinity,

      constraints: BoxConstraints(maxWidth: 360.w),

      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 26.h),

      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(30.r),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildSuccessIcon(),

          AppGap.h(22),

          _buildTitle(),

          AppGap.h12,

          _buildDescription(),

          AppGap.h(26),

          _buildProgressBar(),

          AppGap.h(10),

          _buildRedirectingText(),
        ],
      ),
    );
  }

  Widget _buildSuccessIcon() {
    return Container(
      width: 112.r,
      height: 112.r,

      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.gradientMint,
        border: Border.all(color: AppColors.border, width: 1),
      ),

      child: Center(
        child: Container(
          width: 84.r,
          height: 84.r,

          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppGradients.buttonGradient,
          ),

          child: Icon(
            Icons.key_rounded,
            color: AppColors.white,
            size: AppSize.icon36,
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      AppStrings.congratulations,
      textAlign: TextAlign.center,
      style: Styles.textStylePlayfair(
        fontSize: 22,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      AppStrings.accountReadyDescription,
      textAlign: TextAlign.center,

      style: Styles.textStyleAlata(
        fontSize: 14,
        color: AppColors.textSecondary,
        height: 1.6,
      ),
    );
  }

  Widget _buildProgressBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSize.radius9999),

      child: Container(
        height: 7.h,
        width: double.infinity,

        color: AppColors.gradientMint,

        child: AnimatedBuilder(
          animation: _progressController,

          builder: (context, child) {
            return Align(
              alignment: Alignment.centerLeft,

              child: FractionallySizedBox(
                widthFactor: _progressController.value,
                heightFactor: 1,

                child: Container(
                  decoration: const BoxDecoration(
                    gradient: AppGradients.buttonGradient,
                    borderRadius: BorderRadius.all(Radius.circular(999)),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildRedirectingText() {
    return Text(
      AppStrings.redirecting,
      style: Styles.textStyleAlata(
        fontSize: 12,
        color: AppColors.primary,
      ).copyWith(fontWeight: FontWeight.w600),
    );
  }
}
