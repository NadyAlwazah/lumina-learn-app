import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/styles.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    required this.textInputType,
    this.suffixIcon,
    this.obscureText = false,
    this.validator,
    this.controller,
    this.hintStyle,
    this.prefixIcon,
    this.onTap,
    this.inputFormatters,
    this.onChanged,
    this.readOnly = false,
    this.fillColor = AppColors.textFieldColor,
    this.borderRadius = 12,
    borderColor, this.style,
  });
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final TextInputType textInputType;
  final bool obscureText;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final bool readOnly;
  final Color fillColor;
  final double borderRadius;
  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool isObscured;

  @override
  void initState() {
    super.initState();
    isObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style:widget.style,
      readOnly: widget.readOnly,
      onChanged: widget.onChanged,
      controller: widget.controller,
      validator: widget.validator,
      obscureText: isObscured,
      onTap: widget.onTap,
      keyboardType: widget.textInputType,
      inputFormatters: widget.inputFormatters,

      decoration: InputDecoration(
        isDense: true,

        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),

        hintText: widget.hintText,
        hintStyle: widget.hintStyle ?? Styles.textStyleAlata(fontSize: 16),

        filled: true,
        fillColor: widget.fillColor,

        prefixIcon: widget.prefixIcon,
        prefixIconConstraints: BoxConstraints(minWidth: 36.w, minHeight: 0),

        suffixIcon: widget.obscureText
            ? IconButton(
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(minWidth: 36.w, minHeight: 36.h),
                icon: Icon(
                  isObscured
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.textSecondary,
                  size: 18.sp,
                ),
                onPressed: () {
                  setState(() {
                    isObscured = !isObscured;
                  });
                },
              )
            : widget.suffixIcon,

        suffixIconConstraints: BoxConstraints(minWidth: 36.w, minHeight: 0),

        border: buildBorder(),
        enabledBorder: buildBorder(),
        focusedBorder: buildBorder(),
      ),
    );
  }

  OutlineInputBorder buildBorder({Color borderColor = AppColors.border}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius.r),
      borderSide: BorderSide(width: 1, color: borderColor),
    );
  }
}
