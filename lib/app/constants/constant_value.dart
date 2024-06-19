import 'package:flutter_dotenv/flutter_dotenv.dart';

class ConstantValue {
  static int questionNumber = 5;
  static int emailExistStatusCode = 409;

  static ProductionMode productionMode = ProductionMode.dev;

  static const int timeoutDuration = 30;

  static String vimeoCredential = dotenv.env['VIMEO_CREDENTIAL']!;

  static String stripeBaseUrl = dotenv.env['STRIPE_BASE_URL']!;
  static String stripePublishKey = dotenv.env['STRIPE_PUBLISH_KEY']!;
  static String stripeSecretKey = dotenv.env['STRIPE_SECRET_KEY']!;

  static String baseUrl = dotenv.env['APP_BASE_URL']!;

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
