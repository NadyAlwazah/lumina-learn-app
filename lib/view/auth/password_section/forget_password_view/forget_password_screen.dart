import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/auth/password_section/forget_password_view/widget/recovery_method_card.dart';
import 'package:lumina/view/auth/password_section/verify_forget_password_section/verify_password_view/verify_forget_password_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  RecoveryMethod selectedMethod = RecoveryMethod.email;

  void selectMethod(RecoveryMethod method) {
    setState(() {
      selectedMethod = method;
    });
  }

  void continueToNextStep() {
    final contact = selectedMethod == RecoveryMethod.email
        ? 'priscilla.frank26@gmail.com'
        : '( +1 ) ***-***-*529';

    Get.toNamed(AppRoutes.verifyForgotPassword, arguments: contact);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.white,

      appBar: CustomAppBar(
        leadingPaddingLeft: 20.w,
        title: AppStrings.forgotPassword,
        backgroundColor: Colors.transparent,
        titleFontSize: 24,
        toolbarHeight: 65,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.gradientMint,
              AppColors.white,
              AppColors.gradientBlue,
            ],
            stops: [0.0, 0.48, 1.0],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),

            child: Column(
              children: [
                const Spacer(flex: 4),

                _buildInstruction(),

                AppGap.h24,

                _buildRecoveryMethods(),

                const Spacer(flex: 5),

                _buildContinueButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInstruction() {
    return Text(
      AppStrings.selectRecoveryContact,
      textAlign: TextAlign.center,
      style: Styles.textStyleAlata(
        fontSize: 14,
        color: AppColors.textSecondary,
      ),
    );
  }

  Widget _buildRecoveryMethods() {
    return Column(
      children: [
        RecoveryMethodCard(
          title: AppStrings.viaEmail,
          value: 'priscilla.frank26@gmail.com',
          icon: Icons.mail_outline,
          isEmail: true,
          isSelected: selectedMethod == RecoveryMethod.email,
          onTap: () => selectMethod(RecoveryMethod.email),
        ),

        AppGap.h12,

        RecoveryMethodCard(
          title: AppStrings.viaSms,
          value: '( +1 ) 480-894-5529',
          icon: Icons.sms_outlined,
          isEmail: false,
          isSelected: selectedMethod == RecoveryMethod.sms,
          onTap: () => selectMethod(RecoveryMethod.sms),
        ),
      ],
    );
  }

  Widget _buildContinueButton() {
    return CustomButton(
      text: AppStrings.continueText,
      onPressed: continueToNextStep,
      minHeight: 56,
      trailingAtEnd: true,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      trailing: Container(
        width: 40.r,
        height: 40.r,
        decoration: const BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.arrow_forward, color: AppColors.primary),
      ),
      textStyle: Styles.textStyleAlata(fontSize: 14, color: AppColors.white),
    );
  }
}
