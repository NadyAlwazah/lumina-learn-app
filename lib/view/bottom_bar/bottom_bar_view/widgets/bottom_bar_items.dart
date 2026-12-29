import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_model/nav_item.dart';

class BottomBarItems {
  static List<NavItem> items = [
    const NavItem(
      icon: Icon(Icons.home_outlined),
      activeIcon: Icon(Icons.home),
      label: AppStrings.home,
    ),
    NavItem(
      icon: SvgPicture.asset(AppIcons.menuBookOutlineSvg),
      activeIcon: SvgPicture.asset(AppIcons.menuBookSvg),
      label: AppStrings.courses,
    ),
    const NavItem(
      icon: Icon(Icons.chat_bubble_outline),
      activeIcon: Icon(Icons.chat_bubble),
      label: AppStrings.inbox,
    ),
    const NavItem(
      icon: Icon(Icons.account_balance_wallet_outlined),
      activeIcon: Icon(Icons.account_balance_wallet),
      label: AppStrings.wallet,
    ),
    const NavItem(
      icon: Icon(Icons.person_outline),
      activeIcon: Icon(Icons.person),
      label: AppStrings.profile,
    ),
  ];
}
