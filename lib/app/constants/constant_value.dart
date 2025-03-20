import 'package:flutter_dotenv/flutter_dotenv.dart';

class ConstantValue {
  static int questionNumber = 5;
  static int emailExistStatusCode = 409;

  static const int timeoutDuration = 20;

  static String vimeoCredential = dotenv.env['VIMEO_CREDENTIAL']!;

  static String stripeBaseUrl = dotenv.env['STRIPE_BASE_URL']!;
  static String stripePublishKey = dotenv.env['STRIPE_PUBLISH_KEY']!;

  static String baseUrl = dotenv.env['APP_BASE_URL']!;

  static bool isTestMode = true;
  static String supportEmail = "support@in-sidegolf.fr";
  static String analyserVideoTitle = "Parce que nous voulons le meilleur pour vous !";
  static String analyserVideoDescription = 'Découvrir prochainement l’analyseur vidéo pour ajuster votre sensation et la réalité de votre swing.';
  static String analyserVideoCoach = 'La Team InsideGolf';

  static const int programTrainingLayoutIndex = 0;
  static const int topTrainingLayoutIndex = 1;
  static const int speedTrainingLayoutIndex = 2;
  static const int faultsTrainingLayoutIndex = 3;
  static const int morphotypeTrainingLayoutIndex = 4;
  static const int freeVideoTrainingLayoutIndex = 5;
  static const int proVideoTrainingLayoutIndex = 6;
  static const int customSectionLayoutIndex = 7;

  static const int planIndex = 0;
  static const int testingIndex = 1;
  static const int trainingIndex = 2;
  static const int videoIndex = 3;
  static const int profilIndex = 4;
  static const int detailsScreenIndex = 5;

  static int currentTabIndex = trainingIndex;
}
