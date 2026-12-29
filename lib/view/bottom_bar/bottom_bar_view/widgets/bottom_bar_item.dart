import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_model/nav_item.dart';

class BottomBarItem extends StatelessWidget {
  const BottomBarItem({
    super.key,
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final NavItem item;
  final bool selected;
  final VoidCallback onTap;

  static const Color activeColor = Color(0xFF006B4F);
  static const Color inactiveColor = Color(0xFF3D4943);

  @override
  Widget build(BuildContext context) {
    final Color color = selected ? activeColor : inactiveColor;

    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          // Icon(
          //   selected ? item.activeIcon : item.icon,
          //   size: 24.r,
          //   color: color,
          // ),
          SizedBox.square(
            dimension: 24.r,
            child: IconTheme(
              data: IconThemeData(size: 24.r, color: color),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                child: selected ? item.activeIcon : item.icon,
              ),
            ),
          ),

          SizedBox(height: 4.h),

          Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
