import 'package:flutter_dotenv/flutter_dotenv.dart';

class ConstantValue {
  static int questionNumber = 5;
  static int emailExistStatusCode = 409;

  static ProductionMode productionMode = ProductionMode.preprod;

  static const int timeoutDuration = 30;

  static String vimeoCredential = dotenv.env['VIMEO_CREDENTIAL']!;
  static String vimeoAccessToken = "";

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
}

enum ProductionMode { dev, preprod, prod }
