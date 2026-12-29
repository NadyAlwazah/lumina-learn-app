import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_controller/bottom_bar_controller.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_view/widgets/custom_bottom_bar.dart';
import 'package:lumina/view/courses/courses_view/courses_view.dart';
import 'package:lumina/view/home/home_view/home_view.dart';
import 'package:lumina/view/inbox/inbox_view/inbox_view.dart';
import 'package:lumina/view/profile/profile_view/profile_view.dart';
import 'package:lumina/view/wallet/wallet_view/wallet_view.dart';

class BottomBarView extends GetView<BottomBarController> {
  const BottomBarView({super.key});
  static const List<Widget> _pages = [
    HomeView(),
    CoursesView(),
    InboxView(),
    WalletView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: _pages,
        ),
      ),
      bottomNavigationBar: const CustomBottomBar(),
    );
  }
}
