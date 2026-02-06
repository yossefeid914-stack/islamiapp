import 'package:flutter/material.dart';
import 'package:islamiapp/home/tabs/radio/radio_item_widget.dart';
import 'package:islamiapp/utils/app_colors.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xB3202020),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              dividerColor: AppColors.transparentColor,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorColor: AppColors.primaryColor,
              labelColor: AppColors.blackColor,
              unselectedLabelColor: AppColors.whiteColor,
              indicator: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),

              tabs: const [
                Tab(child: Text("Radio")),
                Tab(child: Text("Reciters")),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView.builder(
                  itemBuilder: (context, index) => RadioItemWidget(),
                  itemCount: 10,
                ),
                ListView.builder(
                  itemBuilder: (context, index) => RadioItemWidget(),
                  itemCount: 10,
                ),
              ],
            ),
          ),
        ],
      ),
    );

    // Container(
    //   width: size.width,
    //    // height: size.height*0.02
    //   decoration: BoxDecoration(
    //     color: AppColors.primaryColor,
    //     borderRadius: BorderRadius.circular(12),
    //     image: const DecorationImage(image: AssetImage(AppAssets.radioMosque),fit: BoxFit.fill)
    //   ),
    // ),
    // Center(child: Text('Radio',style: AppStyles.bold16white,),),
    // Center(child: Text('Reciters',style: AppStyles.bold16white,),),
  }
}
