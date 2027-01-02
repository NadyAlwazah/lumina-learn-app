import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/wallet/wallet_model/wallet_model.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Container(
      // not responsive
      padding:EdgeInsets.all(10),
      decoration: BoxDecoration(
  gradient: LinearGradient(
    colors: [
      Color(transaction.gradientStart),
      Color(transaction.gradientEnd),
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  ),
  borderRadius: BorderRadius.circular(32.r),
  border: Border.all(
    color: AppColors.border,
    width: 1,
  ),
),
      child: Row(
        children: [
          Image.asset(transaction.imageUrl,height:90.h ,width:90.w ,),

          AppGap.w12,

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // not responsive
                SizedBox(height: 5,),
                Text(
                  transaction.title,
                  style: Styles.textStyleAlata(
                    fontSize: 14,
                    color: AppColors.textPrimary,
                    letterSpacing: 0
                  ),
                ),
                Row(
                  children: [
                    Text(
                      transaction.category,
                      style: Styles.textStyleAlata(fontSize: 12),
                    ),
                    Text(' . ', style: Styles.textStyleAlata(fontSize: 12)),
                    Text(
                      '\$${transaction.price.toStringAsFixed(2)}',
                      style: Styles.textStyleAlata(fontSize: 12),
                    ),
                  ],
                ),
AppGap.h4,
                SizedBox(width: 47,
                  child: CustomButton(
                    text: transaction.paymentStatus,
                    textStyle: Styles.textStyleAlata(fontSize: 11,letterSpacing: 0.3,color: AppColors.white),
                    onPressed: null,
                    isExpanded: false,
                    minHeight: 20,
                    
                    
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                   
                  ),
                ),
                
                // not responsive
                SizedBox(height: 5,)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
