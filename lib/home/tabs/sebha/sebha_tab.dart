import 'package:flutter/material.dart';
import 'package:islamiapp/utils/app_assets.dart';
import 'package:islamiapp/utils/app_styles.dart';

class SebhaTab extends StatefulWidget {
  SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  List<String> zekrList = [
    'سبحان الله',
    "الحمد لله",
    "لا اله الا لله",
    " الله اكبر",
    "أستغفر الله",
  ];
  int index = 0;
  int counter = 0;
  int angle = 0;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
          style: AppStyles.bold36white,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Image.asset(AppAssets.sebhaHead),
            Stack(
              alignment: Alignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: size.height * 0.09),
                  child: GestureDetector(
                    onTap: () {
                      counter++;
                      angle++;
                      if (counter % 33 == 0) {
                        index++;
                        if (index == zekrList.length) {
                          index = 0;
                          counter = 0;
                        }
                      }
                      setState(() {});
                    },

                    child: Transform.rotate(
                      angle: angle / 3,
                      child: Image.asset(AppAssets.sebhaBody),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: size.height * 0.07),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(zekrList[index], style: AppStyles.bold36white),
                      Text('$counter', style: AppStyles.bold36white),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
