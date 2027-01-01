import 'package:get/get.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/view/auth/password_section/success_acount/accont_ready.dart';
import 'package:lumina/view/auth/password_section/verify_forget_password_section/binding/verify_forgot_password_binding.dart';
import 'package:lumina/view/auth/password_section/verify_forget_password_section/verify_password_view/verify_forget_password_screen.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_binding/bottom_bar_binding.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_view/bottom_bar_view.dart';
import 'package:lumina/view/auth/password_section/forget_password_view/forget_password_screen.dart';
import 'package:lumina/view/splash/splash_view/splash_view.dart';

class AppPages {
  static final List<GetPage<dynamic>> getPages = [
    GetPage(name: AppRoutes.kSplash, page: () => const SplashView()),
    GetPage(
      name: AppRoutes.kBottomBar,
      page: () => const BottomBarView(),
      binding: BottomBarBinding(),
    ),
    GetPage(
      name: AppRoutes.kForgotPassword,
      page: () => const ForgotPasswordScreen(),
    ),
    GetPage(
      name: AppRoutes.kAccountReady,
      page: () => const AccontReady(homeRoute: AppRoutes.kBottomBar),
    ),

    GetPage(
      name: AppRoutes.verifyForgotPassword,
      page: () => VerifyForgotPasswordScreen(contact: Get.arguments as String),
      binding: VerifyForgotPasswordBinding(),
    ),
  ];
}
