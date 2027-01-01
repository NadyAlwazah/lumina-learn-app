import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/view/home/model/offer_model.dart';

class OfferCard extends StatelessWidget {
  const OfferCard({super.key, required this.offer});

  final OfferModel offer;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: AppSize.s20,
        right: AppSize.s20,
        top: 16.h,
        bottom: 32.h,
      ),
      decoration: BoxDecoration(
        gradient: AppGradients.buttonGradient,
        borderRadius: BorderRadius.circular(AppSize.radius32),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.topStart,
          child: SizedBox(
            width: constraints.maxWidth,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  offer.discount,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Styles.textStyleSplineSansMonoNumbers(
                    fontSize: 13,
                    color: AppColors.gradientMint,
                  ),
                ),

                AppGap.h4,

                Text(
                  offer.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Styles.textStylePlayfair(
                    fontSize: 24,
                    color: AppColors.white,
                  ),
                ),

                AppGap.h4,

                Text(
                  offer.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Styles.textStyleAlata(color: AppColors.gradientMint),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
