import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/auth/password_section/verify_forget_password_section/verify_forget_password_controller/verify_forgot_password_controller.dart';

class VerifyForgotPasswordScreen
    extends GetView<VerifyForgotPasswordController> {
  final String contact;

  const VerifyForgotPasswordScreen({super.key, required this.contact});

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

                _buildOtpFields(),

                AppGap.h24,

                _buildResendCode(),

                AppGap.h24,

                _buildVerifyButton(),

                const Spacer(flex: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Display the contact receiving the OTP.
  Widget _buildInstruction() {
    return Text.rich(
      TextSpan(
        style: Styles.textStyleAlata(
          fontSize: 14,
          color: AppColors.textPrimary,
        ),
        children: [
          const TextSpan(text: AppStrings.codeSentTo),
          TextSpan(
            text: contact,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  // Build OTP input fields.
  Widget _buildOtpFields() {
    return GetBuilder<VerifyForgotPasswordController>(
      id: 'otp',
      builder: (controller) {
        return Row(
          children: List.generate(VerifyForgotPasswordController.otpLength, (
            index,
          ) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: _buildOtpField(index, controller),
              ),
            );
          }),
        );
      },
    );
  }

  // Build a single OTP field.
  Widget _buildOtpField(int index, VerifyForgotPasswordController controller) {
    final isFocused = controller.focusNodes[index].hasFocus;

    final hasValue = controller.otpControllers[index].text.isNotEmpty;

    final isLastField = index == VerifyForgotPasswordController.otpLength - 1;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      height: 64.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isFocused ? AppColors.primary : AppColors.border,
          width: isFocused ? 2 : 1,
        ),
      ),
      child: Center(
        child: TextField(
          controller: controller.otpControllers[index],
          focusNode: controller.focusNodes[index],
          keyboardType: TextInputType.number,
          textInputAction: isLastField
              ? TextInputAction.done
              : TextInputAction.next,
          textAlign: TextAlign.center,
          maxLength: 1,

          // Hide the entered digit in the last field,
          // even when it is currently focused.
          obscureText: hasValue && (!isFocused || isLastField),
          obscuringCharacter: '*',

          cursorColor: AppColors.primary,
          style: Styles.textStyleAlata(
            fontSize: 22,
            color: isFocused ? AppColors.primary : AppColors.textPrimary,
          ).copyWith(fontWeight: FontWeight.w600),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(
            counterText: '',
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
          onChanged: (value) {
            controller.onCodeChanged(value, index);
          },
          onSubmitted: (_) {
            if (controller.isOtpComplete) {
              controller.verifyCode();
            }
          },
        ),
      ),
    );
  }

  // Display resend countdown.
  Widget _buildResendCode() {
    return Obx(() {
      final seconds = controller.remainingSeconds.value;

      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            AppStrings.resendCodeIn,
            style: Styles.textStyleAlata(fontSize: 14),
          ),
          if (seconds > 0)
            Text(
              '${seconds}s',
              style: Styles.textStyleAlata(
                fontSize: 14,
                color: AppColors.primary,
              ).copyWith(fontWeight: FontWeight.w600),
            )
          else
            TextButton(
              onPressed: controller.resendCode,
              child: Text(
                AppStrings.resendCode,
                style: Styles.textStyleAlata(
                  fontSize: 14,
                  color: AppColors.primary,
                ),
              ),
            ),
        ],
      );
    });
  }

  // Build verify button.
  Widget _buildVerifyButton() {
    return GetBuilder<VerifyForgotPasswordController>(
      id: 'otp',
      builder: (controller) {
        return CustomButton(
          text: AppStrings.verify,
          onPressed: controller.verifyCode,
          minHeight: 42,
          trailing: const Icon(Icons.arrow_forward, size: 18),
          trailingSpacing: 8,
        );
      },
    );
  }
}
