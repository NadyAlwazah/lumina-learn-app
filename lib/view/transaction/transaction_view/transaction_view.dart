import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/circle_icon.dart';
import 'package:lumina/view/transaction/transaction_controller/transactions_controller.dart';
import 'package:lumina/view/transaction/transaction_widget/transaction_card.dart';

class TransactionView extends GetView<TransactionsController> {
  const TransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColors.white,
      
appBar: PreferredSize(
  preferredSize: const Size.fromHeight(kToolbarHeight),
  child: Obx(
    () => CustomAppBar(
      backgroundColor: AppColors.white,
      title: controller.isSearching.value ? '' : 'Transactions',
      titleStyle: Styles.textStylePlayfair(letterSpacing: -0.3,fontSize: 24),
      leadingPaddingLeft: 20,
      actions: [
        if (controller.isSearching.value)
          SizedBox(
            width: 180.w,
            child: TextField(
              controller: controller.searchTextController,
              onChanged: controller.searchTransactions,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Search transactions...',
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        CircleIcon(
          onPressed: controller.toggleSearch,
          gradient: const LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.secondary,
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          iconColor: AppColors.white,
          child: Icon(
            controller.isSearching.value
                ? Icons.close
                : Icons.search,
            size: 14,
          ),
        ),
        SizedBox(width: 20.w),
      ],
    ),
  ),
),

      body: Padding(
        padding: AppPadding.defaultPaddingScreen,
        child: Obx(
          () => ListView.separated(
            itemCount: controller.transactions.length,
            separatorBuilder: (context, index) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final transaction = controller.transactions[index];

              return TransactionCard(
                transaction: transaction,
              );
            },
          ),
        ),
      ),
    );
  }
}