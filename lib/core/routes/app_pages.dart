import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/view/auth/password_section/success_acount/accont_ready.dart';
import 'package:lumina/view/auth/password_section/verify_forget_password_section/binding/verify_forgot_password_binding.dart';
import 'package:lumina/view/auth/password_section/verify_forget_password_section/verify_password_view/verify_forget_password_screen.dart';
import 'package:lumina/view/auth/password_section/forget_password_view/forget_password_screen.dart';
import 'package:lumina/view/add_new_card/new_card_binding/new_card_binding.dart';
import 'package:lumina/view/add_new_card/new_card_view/new_card_view.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_binding/bottom_bar_binding.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_view/bottom_bar_view.dart';
import 'package:lumina/view/lets_in/lets_in_binding/lets_in_binding.dart';
import 'package:lumina/view/lets_in/lets_in_view/lets_in_view.dart';
import 'package:lumina/view/onboarding/onboarding_bindings/onboarding_binding.dart';
import 'package:lumina/view/onboarding/onboarding_view/onboarding_view.dart';
import 'package:lumina/view/payment_options/bindings/payment_options_binding.dart';
import 'package:lumina/view/payment_options/payment_options_view/payment_options_view.dart';
import 'package:lumina/view/splash/splash_binding/splash_binding.dart';
import 'package:lumina/view/courses/course_details/course_details_binding/course_details_binding.dart';
import 'package:lumina/view/courses/course_details/course_details_view/course_details_view.dart';
import 'package:lumina/view/edit_profile/edit_profile_view/edit_profile_view.dart';
import 'package:lumina/view/profile/profile_binding/profile_binding.dart';
import 'package:lumina/view/notification/bindings/notification_bindings.dart';
import 'package:lumina/view/notification/notification_settings/notification_settings_view/notification_settings_view.dart';
import 'package:lumina/view/courses/popular_courses/binding/popular_courses_binding.dart';
import 'package:lumina/view/courses/popular_courses/popular_courses_view/popular_courses_view.dart';
import 'package:lumina/view/profile/profile_view/profile_view.dart';
import 'package:lumina/view/security/security_binding/security_binding.dart';
import 'package:lumina/view/security/security_view/security_view.dart';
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
      name: AppRoutes.kLetsIn,
      page: () => const LetsInView(),
      binding: LetsInBinding(),
    ),
    // مؤقتتان إلى أن تُبنى الصفحتان
    GetPage(
      name: AppRoutes.kSignin,
      page: () => const Scaffold(body: Center(child: Text('Sign In'))),
    ),
    GetPage(
      name: AppRoutes.kSignup,
      page: () => const Scaffold(body: Center(child: Text('Sign Up')))),

    GetPage(name: AppRoutes.kSplash,
     page: () => const SplashView() , 
     binding: SplashBinding()),

    GetPage(name: AppRoutes.kNotificationSettings,
     page: () => const NotificationSettingsView()
    ,binding:NotificationSettingsBinding()),

    GetPage(
      name: AppRoutes.kEditeProfile,
      page: () => const EditProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.kBottomBar,
      page: () => const BottomBarView(),
      binding: BottomBarBinding(),
    ),
        GetPage(name: AppRoutes.kProfile,
         page: () => const ProfileView(),
         binding: ProfileBinding(),),

         GetPage(name: AppRoutes.kCourseDetails,
         page: () =>  CourseDetailsView(courseId: Get.arguments as String ),
         binding: CourseDetailsBinding(),),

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
      binding: VerifyForgotPasswordBinding(),),

    GetPage(
      name: AppRoutes.kAddNewCard,
      page: () => const AddNewCardView(),
      binding: AddNewCardBinding(),
    ),

    GetPage(
      name: AppRoutes.kSecurity,
      page: () => const SecurityView(),
      binding: SecurityBinding(),
    ),
    
    GetPage(
      name: AppRoutes.kPopularCourses,
      page: () => const PopularCoursesView(),
      binding: PopularCoursesBinding(),
    ),
    GetPage(
      name: AppRoutes.kPayOptions,
      page: () => const PaymentOptionsView(),
      binding: PaymentMethodBinding(),
    
    ),
  ];
}
