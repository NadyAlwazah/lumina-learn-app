import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/classes/validators.dart';

import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';

import 'package:lumina/core/widgets/custom_text_form_field.dart';
import 'package:lumina/view/auth/password_section/success_acount/password_reset_success.dart';

class CreateNewPasswordPage extends StatefulWidget {
  const CreateNewPasswordPage({super.key});

  @override
  State<CreateNewPasswordPage> createState() => _CreateNewPasswordPageState();
}

class _CreateNewPasswordPageState extends State<CreateNewPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (!_formKey.currentState!.validate()) return;
    Get.off(
      () => const PasswordResetSuccessView(homeRoute: AppRoutes.kBottomBar),
    );
    // TODO: Connect with password reset API.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.lightBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              CustomAppBar(
                title: AppStrings.createNewPassword,
                backgroundColor: Colors.transparent,
                titleFontSize: 22,
                leadingPaddingLeft: 20.w,
              ),

              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 24.h,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight - 48.h,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildPasswordIcon(),

                            AppGap.h24,

                            _buildPasswordForm(),

                            AppGap.h24,

                            _buildContinueButton(),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordIcon() {
    return Container(
      width: 96.r,
      height: 96.r,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF006B67), Color(0xFF006399)],
        ),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Icon(Icons.lock_reset_rounded, size: 40.sp, color: Colors.white),
    );
  }

  Widget _buildPasswordForm() {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.createYourNewPassword,
              style: Styles.textStylePlayfair(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),

            AppGap.h12,

            CustomTextFormField(
              hintText: AppStrings.password,
              textInputType: TextInputType.visiblePassword,
              controller: _passwordController,
              obscureText: true,
              prefixIcon: Icon(
                Icons.lock_outline,
                size: AppSize.icon16,
                color: AppColors.primary,
              ),
              validator: Validators.validatePassword,
            ),

            AppGap.h12,

            CustomTextFormField(
              hintText: AppStrings.confirmPassword,
              textInputType: TextInputType.visiblePassword,
              controller: _confirmPasswordController,
              obscureText: true,
              prefixIcon: Icon(
                Icons.lock_outline,
                size: AppSize.icon16,
                color: AppColors.secondary,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppStrings.pleaseConfirmPassword;
                }

                if (value != _passwordController.text) {
                  return AppStrings.passwordsDoNotMatch;
                }

                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return CustomButton(
      text: AppStrings.continueText,
      onPressed: _onContinue,
      minHeight: 44,
      trailing: const Icon(Icons.arrow_forward),
      trailingAtEnd: true,
      textAlign: TextAlign.center,
    );
  }
}
