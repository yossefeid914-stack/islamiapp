import 'package:flutter/material.dart';
import 'package:islamiapp/home/onboarding/dot_indicator.dart';
import 'package:islamiapp/home/onboarding/onboarding_model.dart';
import 'package:islamiapp/utils/app_assets.dart';
import 'package:islamiapp/utils/app_colors.dart';
import 'package:islamiapp/utils/app_routes.dart';
import 'package:islamiapp/utils/app_styles.dart';

class OnboardingScreen extends StatefulWidget {
  static const String routeName = 'onboarding_screen';

  OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  List<OnboardingModel> onBoardingList = [
    OnboardingModel(
      imagePath: AppAssets.onBoarding1,
      title: 'Welcome To Isalmi App',
    ),
    OnboardingModel(
      imagePath: AppAssets.onBoarding2,
      title: 'Welcome To Isalmi',
      description: 'We Are Very Excited To Have You In Our Community',
    ),
    OnboardingModel(
      imagePath: AppAssets.onBoarding3,
      title: 'Reading the Quran',
      description: 'Read, and your Lord is the Most Generous',
    ),
    OnboardingModel(
      imagePath: AppAssets.onBoarding4,
      title: 'Bearish',
      description: 'Praise the name of your Lord, the Most High',
    ),
    OnboardingModel(
      imagePath: AppAssets.onBoarding5,
      title: 'Holy Quran Radio',
      description:
          'You can listen to the Holy Quran Radio\nthrough the application for free and easily',
    ),
  ];

  @override
  void initState() {
    _pageController.addListener(() {
      currentIndex = _pageController.page!.toInt();
      setState(() {});
    });
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Image.asset(AppAssets.islamiLogo),
            SizedBox(height: size.height * 0.05),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Image.asset(
                        onBoardingList[index].imagePath,
                        height: size.height * 0.45,
                      ),

                      SizedBox(height: size.height * 0.03),

                      Text(
                        onBoardingList[index].title,
                        style: AppStyles.bold24primary,
                      ),
                      SizedBox(height: size.height * 0.03),

                      if (onBoardingList[index].description != null)
                        Padding(
                          padding: EdgeInsets.only(
                            top: size.height * 0.02,
                            left: size.height * 0.03,
                            right: size.height * 0.03,
                          ),
                          child: Text(
                            onBoardingList[index].description!,
                            style: AppStyles.bold20primary,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      const Spacer(),
                    ],
                  );
                },
                itemCount: onBoardingList.length,
              ),
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: currentIndex != 0
                          ? () {
                              _pageController.animateToPage(
                                currentIndex - 1,
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.bounceInOut,
                              );
                            }
                          : null,
                      child: Text(
                        currentIndex != 0 ? 'Back' : '',
                        style: AppStyles.bold16white.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        if (currentIndex == 4) {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.homeRouteName,
                          );
                        } else {
                          _pageController.animateToPage(
                            currentIndex + 1,
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.bounceInOut,
                          );
                        }
                      },
                      child: Text(
                        currentIndex != 4 ? 'Next' : 'Finish',
                        style: AppStyles.bold16white.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DotIndicator(active: currentIndex == 0),
                    DotIndicator(active: currentIndex == 1),
                    DotIndicator(active: currentIndex == 2),
                    DotIndicator(active: currentIndex == 3),
                    DotIndicator(active: currentIndex == 4),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
