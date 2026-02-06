import 'package:flutter/material.dart';
import 'package:islamiapp/home/tabs/quran/widget/sura_item_widget.dart';
import 'package:islamiapp/model/quran_resources.dart';
import 'package:islamiapp/utils/app_assets.dart';
import 'package:islamiapp/utils/app_colors.dart';
import 'package:islamiapp/utils/app_routes.dart';
import 'package:islamiapp/utils/app_styles.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filterList = List.generate(114, (index) => index);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height * 0.02,
          children: [
            TextField(
              cursorColor: AppColors.primaryColor,
              style: AppStyles.bold16white,
              decoration: InputDecoration(
                enabledBorder: builtDecorationBorder(),
                focusedBorder: builtDecorationBorder(),
                prefixIcon: Image.asset(AppAssets.quranSearch),
                hintText: 'Sura Name',
                hintStyle: AppStyles.bold16white,
              ),
              onChanged: (newText) {
                searchByNewText(newText);
              },
            ),
            Text('Most Recently', style: AppStyles.bold16white),
            SizedBox(
              height: height * 0.16,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.01,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColors.primaryColor,
                    ),
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Al-Anbyia', style: AppStyles.bold24black),
                            Text('الأنبياء', style: AppStyles.bold24black),
                            Text('112 Verses', style: AppStyles.bold24black),
                          ],
                        ),
                        Image.asset(AppAssets.mostRecentImg),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(width: width * 0.04);
                },
                itemCount: 10,
              ),
            ),
            Text('Sura List', style: AppStyles.bold16white),
            Expanded(
              child: filterList.isEmpty
                  ? Center(
                      child: Text(
                        'No Sura Found',
                        style: AppStyles.bold20white,
                      ),
                    )
                  : ListView.separated(
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            //todo: navigate to sura details screen
                            Navigator.of(context).pushNamed(
                              AppRoutes.suraDetailsScreenRouteName,
                              arguments: filterList[index],
                            );
                          },
                          child: SuraItemWidget(index: filterList[index]),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: height * 0.01,
                          ),
                          child: Divider(
                            indent: width * 0.06,
                            endIndent: width * 0.06,
                            color: AppColors.whiteColor,
                            thickness: 2,
                          ),
                        );
                      },
                      itemCount: filterList.length,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder builtDecorationBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
    );
  }

  void searchByNewText(String newtext) {
    List<int> searchResultList = [];
    //todo: capital
    ///todo: small
    for (int i = 0; i < QuranResources.englishQuranSuraList.length; i++) {
      if (QuranResources.englishQuranSuraList[i].toLowerCase().contains(
        newtext.toLowerCase(),
      )) {
        searchResultList.add(i);
      }
    }
    for (int i = 0; i < QuranResources.arabicQuranSuraList.length; i++) {
      if (QuranResources.arabicQuranSuraList[i].contains(newtext)) {
        searchResultList.add(i);
      }
    }
    filterList = searchResultList;
    setState(() {});
  }
}
