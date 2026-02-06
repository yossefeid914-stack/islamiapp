import 'package:flutter/material.dart';
import 'package:islamiapp/utils/app_styles.dart';

import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';

class RadioItemWidget extends StatefulWidget {
  RadioItemWidget({super.key});

  @override
  State<RadioItemWidget> createState() => _RadioItemWidgetState();
}

class _RadioItemWidgetState extends State<RadioItemWidget> {
  bool isPlay = false;
  bool isFavorite = false;
  bool isMuted = false;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Container(
        margin: EdgeInsets.only(bottom: size.height * 0.01),
        width: size.width,
        height: size.height * 0.15,
        // height: size.height*0.02
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(
              isPlay ? AppAssets.radioLines : AppAssets.radioMosque,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              'Radio Al-Qaria Yassen',
              style: AppStyles.bold20white.copyWith(
                color: AppColors.blackColor,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    isFavorite = !isFavorite;
                    setState(() {});
                  },
                  icon: Icon(
                    isFavorite
                        ? Icons.favorite_border_outlined
                        : Icons.favorite,
                    size: 35,
                    color: AppColors.blackColor,
                  ),
                ),

                IconButton(
                  onPressed: () {
                    isPlay = !isPlay;
                    setState(() {});
                  },
                  icon: Icon(
                    isPlay ? Icons.pause : Icons.play_arrow,
                    size: 35,
                    color: AppColors.blackColor,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    isMuted = !isMuted;
                    setState(() {});
                  },
                  icon: Icon(
                    isMuted ? Icons.volume_off : Icons.volume_up,
                    size: 35,
                    color: AppColors.blackColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
