import 'package:islamiapp/utils/app_assets.dart';

class OnboardingModel {
  String imagePath;
  String title;
  String? description;

  OnboardingModel({
    this.imagePath = AppAssets.islamiLogo,
    this.title = 'Random Text',
    this.description,
  });
}
