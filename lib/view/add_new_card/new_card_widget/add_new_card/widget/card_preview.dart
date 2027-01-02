
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/view/add_new_card/new_card_controlller/add_new_card_controller.dart';


class CardPreview extends GetView<AddNewCardController> {
  const CardPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        width: double.infinity,
        height: 210.h,
        // 20 ???? not responsive : use 
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: AppGradients.buttonGradient,
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(
                 AppIcons.folderAddNewCardSvg,
                 // deprecated 
                  color: Colors.white,
                 
                ),
                Text(
                  AppStrings.lumina,
                 
                  style:Styles.textStyleSplineSansMonoNumbers(fontSize: 11,
                  fontWeight:const FontWeight(500),
                  color:AppColors.textFieldColor ,
                  )
                ),
              ],
            ),

            AppGap.h20,

            // Card Number
            Text(
              controller.cardNumber.value.isEmpty
                  ? '••••  ••••  ••••  ••••'
                  : controller.cardNumber.value,
              style: Styles.textStyleAlata(
                fontSize: 20,
                color: Colors.white,
              ).copyWith(
                letterSpacing: 2,
              ),
            ),

            AppGap.h20,

            // Card Holder and Expiry Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.holder,
                        style: Styles.textStyleAlata(
                          fontSize: 11,
                          color: AppColors.gradientMint,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        controller.cardName.value.isEmpty
                            ? 'YOUR NAME'
                            : controller.cardName.value
                                .toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Styles.textStyleAlata(
                          fontSize: 14,
                          color: AppColors.white,
                          
                        ),
                      ),
                    ],
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                     Text(
                        AppStrings.thru,
                        style: Styles.textStyleAlata(
                          fontSize: 11,
                          color: AppColors.gradientMint,
                        ),
                      ),
                    
                    SizedBox(height: 5.h),
                    Text(
                      controller.expiryDate.value.isEmpty
                          ? 'MM/YY'
                          : controller.expiryDate.value,
                      style: Styles.textStyleSplineSansMonoNumbers(
                        fontSize: 13,
                        letterSpacing: 0,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
