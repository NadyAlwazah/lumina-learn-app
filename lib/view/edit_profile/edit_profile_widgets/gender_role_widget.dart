
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/view/profile/profile_controller/profile_controller.dart';

class GenderRoleWidget extends StatelessWidget {
  const GenderRoleWidget({
    super.key,
    required this.controller,
  });

  final ProfileController controller;

  final List<String> genders = const ['Male', 'Female'];

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Gender
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Gender',
                style: Styles.textStyleAlata(fontSize: 12),
              ),

              AppGap.h8,

              Container(
                height: 54.h,
                padding: AppPadding.textFieldIconsPadding,
                decoration: BoxDecoration(
                  color: AppColors.textFieldColor,
                  borderRadius: BorderRadius.circular(
                    AppSize.radius14,
                  ),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),

                child: DropdownButtonHideUnderline(
                  child: Obx(
                    () => DropdownButton<String>(
                      value: controller.gender.value,
                      isExpanded: true,

                      icon: Icon(
                        Icons.keyboard_arrow_down,
                        color: AppColors.textSecondary,
                        size: 22.sp,
                      ),

                      items: genders.map((gender) {
                        return DropdownMenuItem<String>(
                          value: gender,
                          child: Text(
                            gender,
                            style: Styles.textStyleAlata(
                              fontSize: 15,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        );
                      }).toList(),

                      onChanged: (value) {
                        if (value != null) {
                          controller.gender.value = value;
                        }
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        AppGap.w12,

        // Role
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Role',
                style: Styles.textStyleAlata(fontSize: 13),
              ),

              AppGap.h8,

              SizedBox(
                height: 54.h,
                child: TextFormField(
                  style: Styles.textStyleAlata(
                    fontSize: 14,
                    color: AppColors.textPrimary,
                  ),

                  controller: controller.roleController,

                  keyboardType: TextInputType.text,

                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.textFieldColor,

                    contentPadding:
                        AppPadding.textFieldIconsPadding,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        AppSize.radius14,
                      ),
                      borderSide: const BorderSide(
                        color: AppColors.border,
                      ),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        AppSize.radius14,
                      ),
                      borderSide: const BorderSide(
                        color: AppColors.border,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        AppSize.radius14,
                      ),
                      borderSide: const BorderSide(
                        color: AppColors.border,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
