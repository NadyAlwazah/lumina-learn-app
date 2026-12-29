import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_controller/bottom_bar_controller.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_view/widgets/bottom_bar_item.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_view/widgets/bottom_bar_items.dart';

class CustomBottomBar extends GetView<BottomBarController> {
  const CustomBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE0E8E3), width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 63.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Obx(
              () => Row(
                children: List.generate(
                  BottomBarItems.items.length,
                  (index) => Expanded(
                    child: BottomBarItem(
                      item: BottomBarItems.items[index],
                      selected: controller.currentIndex.value == index,
                      onTap: () => controller.changeTab(index),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
