import 'package:flutter/material.dart';
import 'package:lumina/core/constants/styles.dart';

class FormLabel extends StatelessWidget {
  final String text;

  const FormLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Styles.textStyleAlata(
        fontSize: 14,
        height: 16 / 12,
        letterSpacing: 0.25,
      ),
    );
  }
}
