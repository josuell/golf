import 'package:flutter_dotenv/flutter_dotenv.dart';

class ConstantValue {
  static int questionNumber = 5;
  static int emailExistStatusCode = 409;

  static ProductionMode productionMode = ProductionMode.dev;

  static const int timeoutDuration = 30;

  static String vimeoCredential = dotenv.env['VIMEO_CREDENTIAL']!;
  static String stripePublishKey = dotenv.env['STRIPE_PUBLISH_KEY']!;

  static String baseUrl() {
    switch (ConstantValue.productionMode) {
      case ProductionMode.dev:
        return "http://54.37.227.218:5001";
      case ProductionMode.preprod:
        return "https://preprod.in-sidegolf.com";
      case ProductionMode.prod:
        return "";
      default:
        return "http://54.37.227.218:5001";
    }
  }

  static const int programTrainingLayoutIndex = 0;
  static const int topTrainingLayoutIndex = 1;
  static const int speedTrainingLayoutIndex = 2;
  static const int faultsTrainingLayoutIndex = 3;
  static const int morphotypeTrainingLayoutIndex = 4;
  static const int freeVideoTrainingLayoutIndex = 5;
  static const int proVideoTrainingLayoutIndex = 6;
  static const int customSectionLayoutIndex = 7;
}

enum ProductionMode { dev, preprod, prod }
