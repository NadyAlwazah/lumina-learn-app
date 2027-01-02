import 'package:flutter/material.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';

class AppSegmentedTabBar extends StatelessWidget {
  const AppSegmentedTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
  })  : assert(tabs.length >= 2),
        assert(selectedIndex >= 0 && selectedIndex < tabs.length);

 
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  static const Duration _duration = Duration(milliseconds: 250);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius9999);

    return Container(
      padding: EdgeInsets.all(AppSize.s4),
      decoration: BoxDecoration(
        color: AppColors.textFieldColor,
        borderRadius: radius,
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        children: [
          // المؤشر المتحرك (يدعم RTL و LTR)
          Positioned.fill(
            child: AnimatedAlign(
              duration: _duration,
              curve: Curves.easeInOutCubic,
              alignment: AlignmentDirectional(
                -1 + 2 * selectedIndex / (tabs.length - 1),
                0,
              ),
              child: FractionallySizedBox(
                widthFactor: 1 / tabs.length,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: AppGradients.buttonGradient,
                    borderRadius: radius,
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: [
              for (var i = 0; i < tabs.length; i++)
                Expanded(child: _buildTab(i)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTab(int index) {
    final isSelected = index == selectedIndex;
    final targetColor =
        isSelected ? AppColors.white : AppColors.textSecondary;

    return Semantics(
      button: true,
      selected: isSelected,
      child: TweenAnimationBuilder<Color?>(
        duration: _duration,
        tween: ColorTween(end: targetColor),
        builder: (context, color, _) => CustomButton(
          text: tabs[index],
          onPressed: () {
            if (!isSelected) onChanged(index);
          },
          
          backgroundColor: Colors.transparent,
          textColor: color ?? targetColor,
          minHeight: 40,///// responsive
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.s12,
            vertical: AppSize.s8,
          ),
        ),
      ),
    );
  }
}
