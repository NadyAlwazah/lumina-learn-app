import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/bindings/initialized_binding.dart';
import 'package:lumina/core/routes/app_pages.dart';
import 'package:lumina/core/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await InitializeBinding.init();

  runApp(const LuminaLearnApp());
}

class LuminaLearnApp extends StatelessWidget {
  const LuminaLearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 884),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        initialBinding: InitializeBinding(),
        initialRoute: AppRoutes.kNotificationSettings,
        getPages: AppPages.getPages,
      ),
    );
  }
}
