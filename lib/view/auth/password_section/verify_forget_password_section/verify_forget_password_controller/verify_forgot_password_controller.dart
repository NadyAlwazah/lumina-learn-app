import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:lumina/core/widgets/app_snackbar.dart';
import 'package:lumina/view/auth/password_section/creat_password_section/creat_password_view/creat_password_screen.dart';

class VerifyForgotPasswordController extends GetxController {
  static const int otpLength = 4;
  static const int initialSeconds = 59;

  late final List<TextEditingController> otpControllers;
  late final List<FocusNode> focusNodes;

  final RxInt remainingSeconds = initialSeconds.obs;

  Timer? _timer;

  // Check whether all OTP fields are filled.
  bool get isOtpComplete =>
      otpControllers.every((controller) => controller.text.isNotEmpty);

  // Combine all OTP digits into one code.
  String get otpCode =>
      otpControllers.map((controller) => controller.text).join();

  @override
  void onInit() {
    super.onInit();

    otpControllers = List.generate(otpLength, (_) => TextEditingController());

    focusNodes = List.generate(otpLength, (_) => FocusNode());

    for (final node in focusNodes) {
      node.addListener(_onFocusChanged);
    }

    _startTimer();
  }

  // Update OTP fields when focus changes.
  void _onFocusChanged() {
    update(['otp']);
  }

  // Handle OTP input and move to the next field.
  void onCodeChanged(String value, int index) {
    if (value.isNotEmpty && index < otpLength - 1) {
      focusNodes[index + 1].requestFocus();
    }

    update(['otp']);
  }

  // Start countdown timer.
  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        timer.cancel();
      }
    });
  }

  // Resend OTP code.
  void resendCode() {
    if (remainingSeconds.value > 0) return;

    // TODO: Call resend OTP API.

    for (final controller in otpControllers) {
      controller.clear();
    }

    remainingSeconds.value = initialSeconds;

    update(['otp']);

    _startTimer();
  }

  // Verify OTP code.
  void verifyCode() {
    if (!isOtpComplete) {
      AppSnackbar.warning(
        title: 'Incomplete Code',
        message: 'Please enter all 4 digits before verifying.',
      );
      return;
    }

    final code = otpCode;

    debugPrint('Entered OTP: $code');

    // TODO: Verify OTP using API.

    Get.off(() => const CreateNewPasswordPage());
  }

  @override
  void onClose() {
    _timer?.cancel();

    for (final controller in otpControllers) {
      controller.dispose();
    }

    for (final node in focusNodes) {
      node.removeListener(_onFocusChanged);
      node.dispose();
    }

    super.onClose();
  }
}
