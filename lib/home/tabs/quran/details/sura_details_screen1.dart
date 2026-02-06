import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamiapp/home/tabs/quran/details/sura_content.dart';
import 'package:islamiapp/model/quran_resources.dart';
import 'package:islamiapp/utils/app_assets.dart';
import 'package:islamiapp/utils/app_colors.dart';
import 'package:islamiapp/utils/app_styles.dart';

class SuraDetailsScreen1 extends StatefulWidget {
  SuraDetailsScreen1({super.key});

  @override
  State<SuraDetailsScreen1> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen1> {
  List<String> verses = [];

  String suraContent = '';

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    int index = ModalRoute.of(context)?.settings.arguments as int;

    if (suraContent.isEmpty) {
      loadSuraFile(index);
    }
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.cornerLeft),
                Text(
                  QuranResources.arabicQuranSuraList[index],
                  style: AppStyles.bold24primary,
                ),
                Image.asset(AppAssets.cornerRight),
              ],
            ),
          ),
          Expanded(
            child: suraContent.isEmpty
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                    ),
                  )
                : ListView.separated(
                    padding: EdgeInsets.only(top: height * 0.02),
                    itemBuilder: (context, index) {
                      return SuraContent(content: verses[index], index: index);
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: height * 0.02);
                    },
                    itemCount: verses.length,
                  ),
          ),
          Image.asset(AppAssets.mosqueImage),
        ],
      ),
      appBar: AppBar(
        title: Text(
          QuranResources.englishQuranSuraList[index],
          style: AppStyles.bold24primary,
        ),
      ),
    );
  }

  Future<void> loadSuraFile(int index) async {
    String fileContent = await rootBundle.loadString(
      'assets/files/quran/${index + 1}.txt',
    );
    List<String> lines = fileContent.split('\n');

    for (int i = 0; i < lines.length; i++) {
      lines[i] += '[${i + 1}]';
      // print(lines[i]);
    }
    suraContent = lines.join(' ');
    verses = lines;
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
