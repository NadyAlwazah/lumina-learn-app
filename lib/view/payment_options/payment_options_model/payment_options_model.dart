import 'package:flutter/material.dart';

/// Model: بيانات طريقة الدفع
class PaymentMethodModel {
  final String title;
  final String? subtitle;

  /// مسار أيقونة SVG، وإذا null بتظهر الأيقونة الافتراضية
  final String? iconPath;
  final Color? iconBackgroundColor;

  const PaymentMethodModel({
    required this.title,
    this.subtitle,
    this.iconPath,
    this.iconBackgroundColor,
  });
}
