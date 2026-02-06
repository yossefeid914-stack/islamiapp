import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamiapp/model/hadeeth.dart';
import 'package:islamiapp/utils/app_assets.dart';
import 'package:islamiapp/utils/app_colors.dart';
import 'package:islamiapp/utils/app_styles.dart';

class HadeethItem extends StatefulWidget {
  final int index;

  // Hadeeth?hadeth;

  HadeethItem({super.key, required this.index});

  @override
  State<HadeethItem> createState() => _HadeethItemState();
}

class _HadeethItemState extends State<HadeethItem> {
  Hadeeth? hadeth;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadeethFile();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(AppAssets.hadethBackGround)),
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: hadeth == null
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.02,
                    vertical: height * 0.02,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        AppAssets.leftCornerHadeth,
                        width: width * 0.16,
                      ),
                      Expanded(
                        child: Text(
                          hadeth?.title ?? '',
                          style: AppStyles.bold24black,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Image.asset(
                        AppAssets.rightCorenrHadeth,
                        width: width * 0.16,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                      child: Text(
                        hadeth?.content ?? '',
                        textAlign: TextAlign.center,
                        style: AppStyles.bold16black,
                      ),
                    ),
                  ),
                ),
                Image.asset(
                  AppAssets.mosqueHadeth,
                  width: double.infinity,
                  fit: BoxFit.fill,
                ),
              ],
            ),
    );
  }

  Future<void> loadHadeethFile() async {
    String fileContent = await rootBundle.loadString(
      'assets/files/Hadeeth/h${widget.index}.txt',
    );
    int fileContentIndex = fileContent.indexOf('\n');
    String title = fileContent.substring(0, fileContentIndex);
    String content = fileContent.substring(fileContentIndex + 1);
    hadeth = Hadeeth(title: title, content: content);
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
