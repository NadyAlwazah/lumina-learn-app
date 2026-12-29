import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/styles.dart';

class ButtonContent extends StatelessWidget {
  final String text;
  final Widget? trailing;
  final bool trailingAtEnd;
  final bool isExpanded;
  final TextAlign textAlign;
  final bool trailingAtStart;
  final double trailingSpacing;
  final Color textColor;
  final TextStyle? textStyle;
  const ButtonContent({
    super.key,
    required this.text,
    required this.trailing,
    required this.trailingAtEnd,
    required this.isExpanded,
    required this.textAlign,
    this.trailingAtStart = false,
    this.trailingSpacing = 8,
    this.textColor = Colors.white,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text,
      textAlign: textAlign,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: textStyle ?? Styles.textStyleAlata(color: textColor),
    );

    return Row(
      textDirection: TextDirection.ltr,
      mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (trailingAtStart && trailing != null) ...[
          trailing!,
          SizedBox(width: trailingSpacing.w),
          Flexible(child: label),
        ] else if (trailingAtEnd && isExpanded && trailing != null) ...[
          if (textAlign == TextAlign.center)
            Visibility(
              visible: false,
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: trailing!,
            ),
          Expanded(child: label),
          trailing!,
        ] else ...[
          Flexible(child: label),
          if (trailing != null) ...[
            SizedBox(width: trailingSpacing.w),
            trailing!,
          ],
        ],
      ],
    );
  }
}
