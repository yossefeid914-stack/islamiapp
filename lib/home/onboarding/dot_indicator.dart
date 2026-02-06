import 'package:flutter/material.dart';
import 'package:islamiapp/utils/app_colors.dart';

class DotIndicator extends StatelessWidget {
  bool active;

  DotIndicator({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      height: 10,
      width: active ? 20 : 10,
      duration: Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: active ? AppColors.primaryColor : Colors.grey[400],
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
