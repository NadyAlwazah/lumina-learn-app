import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/view/home/controller/home_controller.dart';
import 'package:lumina/view/home/home_view/widgets/offer_card.dart';

class SpecialOfferBanner extends GetView<HomeController> {
  const SpecialOfferBanner({super.key});

  @override
  Widget build(BuildContext context) {
    if (controller.offers.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 170.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: controller.offerPageController,
            itemCount: controller.offers.length,
            onPageChanged: controller.onOfferPageChanged,
            itemBuilder: (context, index) {
              return OfferCard(offer: controller.offers[index]);
            },
          ),

          Positioned(
            bottom: 18.h,
            child: Obx(
              () => Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(controller.offers.length, (index) {
                  final isActive = index == controller.currentOfferPage.value;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    width: isActive ? AppSize.s24 : AppSize.s8,
                    height: AppSize.s8,
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.ratingColor
                          : AppColors.gradientMint,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
