import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/auth/password_section/creat_password_section/creat_password_view/creat_password_screen.dart';

class VerifyForgotPasswordScreen extends StatefulWidget {
  final String contact;

  const VerifyForgotPasswordScreen({super.key, required this.contact});

  @override
  State<VerifyForgotPasswordScreen> createState() =>
      _VerifyForgotPasswordScreenState();
}

class _VerifyForgotPasswordScreenState
    extends State<VerifyForgotPasswordScreen> {
  static const int _otpLength = 4;
  static const int _initialSeconds = 59;

  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  Timer? _timer;
  int _remainingSeconds = _initialSeconds;

  bool get _isOtpComplete =>
      _controllers.every((controller) => controller.text.isNotEmpty);

  String get _otpCode =>
      _controllers.map((controller) => controller.text).join();

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(_otpLength, (_) => TextEditingController());

    _focusNodes = List.generate(_otpLength, (_) => FocusNode());

    for (final focusNode in _focusNodes) {
      focusNode.addListener(_onFocusChanged);
    }

    _startTimer();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNodes.first.requestFocus();
      }
    });
  }

  void _onFocusChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _onCodeChanged(String value, int index) {
    setState(() {});

    // Move automatically to the next field.
    if (value.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }
  }

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _resendCode() {
    if (_remainingSeconds > 0) return;

    // TODO: Call resend OTP API.

    setState(() {
      _remainingSeconds = _initialSeconds;

      for (final controller in _controllers) {
        controller.clear();
      }
    });

    _focusNodes.first.requestFocus();
    _startTimer();
  }

  void _verifyCode() {
    if (!_isOtpComplete) return;

    final code = _otpCode;

    debugPrint('Entered OTP: $code');
    Get.off(() => const CreateNewPasswordPage());
  }

  @override
  void dispose() {
    _timer?.cancel();

    for (final controller in _controllers) {
      controller.dispose();
    }

    for (final focusNode in _focusNodes) {
      focusNode.removeListener(_onFocusChanged);
      focusNode.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.white,

      appBar: CustomAppBar(
        leadingPaddingLeft: 20.w,
        title: 'Forgot Password',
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

  Widget _buildInstruction() {
    return Text.rich(
      TextSpan(
        style: Styles.textStyleAlata(
          fontSize: 14,
          color: AppColors.textPrimary,
        ),
        children: [
          const TextSpan(text: 'Code has been Sent to '),
          TextSpan(
            text: widget.contact,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildOtpFields() {
    return Row(
      children: List.generate(_otpLength, (index) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child: _buildOtpField(index),
          ),
        );
      }),
    );
  }

  Widget _buildOtpField(int index) {
    final isFocused = _focusNodes[index].hasFocus;

    final hasValue = _controllers[index].text.isNotEmpty;

    final isSelected = isFocused;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      height: 64.h,

      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
          width: isSelected ? 2 : 1,
        ),
      ),

      child: Center(
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],

          keyboardType: TextInputType.number,
          textInputAction: index == _otpLength - 1
              ? TextInputAction.done
              : TextInputAction.next,

          textAlign: TextAlign.center,
          maxLength: 1,
          obscureText: hasValue && !isFocused,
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
            _onCodeChanged(value, index);
          },

          onSubmitted: (_) {
            if (_isOtpComplete) {
              _verifyCode();
            }
          },
        ),
      ),
    );
  }

  Widget _buildResendCode() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Resend Code in ', style: Styles.textStyleAlata(fontSize: 14)),

        if (_remainingSeconds > 0)
          Text(
            '${_remainingSeconds}s',
            style: Styles.textStyleAlata(
              fontSize: 14,
              color: AppColors.primary,
            ).copyWith(fontWeight: FontWeight.w600),
          )
        else
          TextButton(
            onPressed: _resendCode,
            child: Text(
              'Resend Code',
              style: Styles.textStyleAlata(
                fontSize: 14,
                color: AppColors.primary,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildVerifyButton() {
    return CustomButton(
      text: 'Verify',
      onPressed: _isOtpComplete ? _verifyCode : null,
      minHeight: 42,
      trailing: const Icon(Icons.arrow_forward, size: 18),
      trailingSpacing: 8,
    );
  }
}
