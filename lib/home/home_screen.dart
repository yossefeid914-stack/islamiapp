import 'package:flutter/material.dart';
import 'package:islamiapp/home/tabs/hadeth/hadeth_tab.dart';
import 'package:islamiapp/home/tabs/quran/quran_tab.dart';
import 'package:islamiapp/home/tabs/radio/radio_tab.dart';
import 'package:islamiapp/home/tabs/sebha/sebha_tab.dart';
import 'package:islamiapp/home/tabs/time/time_tab.dart';
import 'package:islamiapp/utils/app_assets.dart';
import 'package:islamiapp/utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<String> backGroundImages = [
    AppAssets.quranBg,
    AppAssets.HadethBg,
    AppAssets.SebhaBg,
    AppAssets.RadioBg,
    AppAssets.timeBg,
  ];
  Map<int, String> imagesList = {
    0: AppAssets.quranBg,
    1: AppAssets.HadethBg,
    2: AppAssets.SebhaBg,
    3: AppAssets.RadioBg,
    4: AppAssets.timeBg,
  };
  List<Widget> tabList = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        Container(
          child: Image.asset(
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
            imagesList[selectedIndex]!,
          ),
        ),
        Scaffold(
          body: SafeArea(
            child: Column(
              spacing: height * 0.01,
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(AppAssets.islamiLogo),
                Expanded(child: tabList[selectedIndex]),
              ],
            ),
          ),
          backgroundColor: AppColors.transparentColor,
          bottomNavigationBar: Theme(
            data: Theme.of(
              context,
            ).copyWith(canvasColor: AppColors.primaryColor),
            child: BottomNavigationBar(
              selectedItemColor: AppColors.whiteColor,
              unselectedItemColor: AppColors.blackBgColor,
              // backgroundColor:AppColors.primaryColor,
              // type: BottomNavigationBarType.fixed,
              currentIndex: selectedIndex,
              onTap: (index) {
                selectedIndex = index;
                setState(() {});
              },
              items: [
                builtBottomNavBarItem(
                  iconName: AppAssets.quranIcon,
                  label: 'Quran',
                  index: 0,
                ),
                builtBottomNavBarItem(
                  iconName: AppAssets.hadethIcon,
                  label: 'Hadeth',
                  index: 1,
                ),
                builtBottomNavBarItem(
                  iconName: AppAssets.sebhaIcon,
                  label: 'Sebha',
                  index: 2,
                ),
                builtBottomNavBarItem(
                  iconName: AppAssets.radioIcon,
                  label: 'Radio',
                  index: 3,
                ),
                builtBottomNavBarItem(
                  iconName: AppAssets.timeIcon,
                  label: 'Time',
                  index: 4,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  BottomNavigationBarItem builtBottomNavBarItem({
    required String iconName,
    required String label,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: selectedIndex == index
          ? Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(66),
                color: AppColors.blackBgColor,
              ),
              child: ImageIcon(AssetImage(iconName)),
            )
          : ImageIcon(AssetImage(iconName)),
      label: label,
    );
  }
}
