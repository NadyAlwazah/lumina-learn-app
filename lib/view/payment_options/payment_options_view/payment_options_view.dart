import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/payment_options_widget.dart';

class PaymentOptionsView extends StatefulWidget {
  const PaymentOptionsView({super.key});

  @override
  State<PaymentOptionsView> createState() => _PaymentOptionsViewState();
}

class _PaymentOptionsViewState extends State<PaymentOptionsView> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:CustomAppBar(leadingPaddingLeft:AppPadding.defaultPaddingScreen.left,
      title:AppStrings.paymentOption,
      titleStyle:Styles.textStylePlayfair(fontStyle: FontStyle.normal,),
      onBackPressed: () {},),
      body: SingleChildScrollView(
      child:Padding(padding:AppPadding.defaultPaddingScreen,
      child:  const Column(
        children: [PaymentOptionsTile(
  title: 'Google Pay',
  iconBackgroundColor: Color(0xFFD9F5E6), // الدائرة خضرا فاتحة
  iconColor: Color(0xFF0B6B45),           // الأيقونة خضرا غامقة
)   ],
      ),),),);}}