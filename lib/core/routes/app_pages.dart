import 'package:get/get.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_binding/bottom_bar_binding.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_view/bottom_bar_view.dart';
import 'package:lumina/view/courses/course_details/course_details_binding/course_details_binding.dart';
import 'package:lumina/view/courses/course_details/course_details_view/course_details_view.dart';
import 'package:lumina/view/profile/profile_binding/profile_binding.dart';
import 'package:lumina/view/profile/profile_view/profile_view.dart';
import 'package:lumina/view/splash/splash_view/splash_view.dart';

class AppPages {
  static final List<GetPage<dynamic>> getPages = [
    GetPage(name: AppRoutes.kSplash, page: () => const SplashView()),
    GetPage(
      name: AppRoutes.kBottomBar,
      page: () => const BottomBarView(),
      binding: BottomBarBinding(),
    ),
        GetPage(name: AppRoutes.kProfile,
         page: () => const ProfileView(),
         binding: ProfileBinding(),),
         GetPage(name: AppRoutes.kCourseDetails,
         page: () => const CourseDetailsView(),
         binding: CourseDetailsBinding(),),


  ];
}
