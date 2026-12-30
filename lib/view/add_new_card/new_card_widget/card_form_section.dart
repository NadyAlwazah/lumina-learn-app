import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_text_form_field.dart';
import 'package:lumina/view/add_new_card/new_card_controlller/add_new_card_controller.dart';

class CardFormSection extends GetView<AddNewCardController> {
  const CardFormSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Card Name*',
            style: Styles.textStyleAlata(
              fontSize: 12,
              color: AppColors.textSecondary,
              letterSpacing: 0.25,
            ),
          ),
          SizedBox(height: 4.h),
          CustomTextFormField(
            hintText: 'Enter card holder name',
            textInputType: TextInputType.name,
            controller: controller.cardNameController,
            onChanged: controller.updateCardName,
            validator: controller.validateName,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
            ],
            fillColor: AppColors.textFieldColor,
          ),

          SizedBox(height: 12.h),

          Text(
            'Card Number*',
            style: Styles.textStyleAlata(
              fontSize: 12,
              color: AppColors.textSecondary,
              letterSpacing: 0.25,
            ),
          ),
          SizedBox(height: 4.h),
          CustomTextFormField(
            hintText: 'Enter card number',
            textInputType: TextInputType.number,
            controller: controller.cardNumberController,
            onChanged: controller.updateCardNumber,
            validator: controller.validateCardNumber,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(16),
            ],
            fillColor: AppColors.textFieldColor,
          ),

          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Expiry Date',
                      style: Styles.textStyleAlata(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        letterSpacing: 0.25,
                      ),
                    ),
                    SizedBox(height: 4.h),

                    CustomTextFormField(
                      hintText: 'MM/YY',
                      textInputType: TextInputType.number,
                      controller: controller.expiryDateController,
                      onChanged: controller.updateExpiryDate,
                      validator: controller.validateExpiry,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                        ExpiryDateFormatter(),
                      ],
                      fillColor: AppColors.textFieldColor,
                    ),
                  ],
                ),
              ),
              AppGap.w12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('CVV', style: TextStyle(fontSize: 14.sp)),
                    SizedBox(height: 4.h),
                    CustomTextFormField(
                      hintText: 'Enter CVV',
                      textInputType: TextInputType.number,
                      controller: controller.cvvController,
                      validator: controller.validateCvv,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                      ],
                      obscureText: true,
                      fillColor: AppColors.textFieldColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
