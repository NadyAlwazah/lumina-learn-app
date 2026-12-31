import 'package:get/get.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_binding/bottom_bar_binding.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_view/bottom_bar_view.dart';
import 'package:lumina/view/onboarding/onboarding_bindings/onboarding_binding.dart';
import 'package:lumina/view/onboarding/onboarding_view/onboarding_view.dart';
import 'package:lumina/view/splash/splash_binding/splash_binding.dart';
import 'package:lumina/view/splash/splash_view/splash_view.dart';

class AppPages {
  static final List<GetPage<dynamic>> getPages = [
    GetPage(
      name: AppRoutes.kSplash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: AppRoutes.kOnBoarding,
      page: () => const OnBoardingView(),
      binding: OnBoardingBinding(),
    ),
    GetPage(
      name: AppRoutes.kBottomBar,
      page: () => const BottomBarView(),
      binding: BottomBarBinding(),
    ),
  ];
}
