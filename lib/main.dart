import 'package:flutter/material.dart';
import 'package:islamiapp/home/home_screen.dart';
import 'package:islamiapp/home/onboarding/onboarding_screen.dart';
import 'package:islamiapp/utils/app_routes.dart';
import 'package:islamiapp/utils/app_theme.dart';

import 'home/tabs/quran/details/sura_details_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.routeName,
      routes: {
        AppRoutes.homeRouteName: (context) => HomeScreen(),
        AppRoutes.suraDetailsScreenRouteName: (context) => SuraDetailsScreen(),
        AppRoutes.routeName: (context) => OnboardingScreen(),
      },
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
    );
  }
}
