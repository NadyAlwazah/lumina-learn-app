
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/styles.dart';
class SecurityOptionRow extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showSwitch;
final String? trailingSvg;

  const SecurityOptionRow({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.showSwitch = true,
    this.trailingSvg,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Styles.textStyleAlata()
        ),
       showSwitch
    ? GestureDetector(
        onTap: () => onChanged(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 48,
          height: 28,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            gradient: value ? AppGradients.buttonGradient : null,
            color: value ? null : AppColors.border,
            borderRadius: BorderRadius.circular(9999),
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 200),
            alignment: value
                ? Alignment.centerRight
                : Alignment.centerLeft,
            child: Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      )
    : trailingSvg != null
    ? SvgPicture.asset(trailingSvg!)
    : const SizedBox.shrink(),
      ],
    );
  }
}
