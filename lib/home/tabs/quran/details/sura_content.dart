import 'package:flutter/material.dart';
import 'package:islamiapp/utils/app_styles.dart';

import '../../../../utils/app_colors.dart';

class SuraContent extends StatelessWidget {
  final String content;
  final int index;

  const SuraContent({super.key, required this.content, required this.index});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.04),
      padding: EdgeInsets.only(top: width * 0.04),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.primaryColor, width: 2),
      ),
      child: Text(
        "[${index + 1}] $content",
        textAlign: TextAlign.center,
        style: AppStyles.bold20primary,
      ),
    );
  }
}
