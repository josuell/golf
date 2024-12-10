

import '../models/testing/physic/test_step.dart';
import '../models/testing/practice/practice_home_model.dart';

class PhysicConstants {
  static const int speedId = 0;
  static const int balanceId = 1;
  static const int powerId = 2;
  static const int flexibilityId = 3;
  static const int coordinationId = 4;

  static const String speed = "vitesse";
  static const String balance = "equilibre";
  static const String power = "puissance";
  static const String flexibility = "souplesse";
  static const String coordination = "coordination";

  static List<PracticeHomeModel> skillsList = [
    PracticeHomeModel(name: "vitesse", icon: "icon", link: "link", title: "vitesse "),
    PracticeHomeModel(name: "equilibre", icon: "icon", link: "link", title: "equilibre "),
    PracticeHomeModel(name: "puissance", icon: "icon", link: "link", title: "puissance "),
    PracticeHomeModel(name: "souplesse", icon: "icon", link: "link", title: "souplesse "),
    PracticeHomeModel(name: "coordination", icon: "icon", link: "link", title: "coordination "),
  ];

  //
  // static List<TestStep> testSteps = [
  //   TestStep(
  //     title: 'Test équilibre N°1',
  //     metadata: [
  //       "N° 1 Peut tenir 60 secondes sans tomber",
  //       "N° 1 Peut tenir 50 secondes sans tomber",
  //       "N° 1 Peut tenir 45 secondes sans tomber",
  //       "N° 1 Peut tenir 30 secondes sans tomber",
  //       "N° 1 Peut tenir 20 secondes sans tomber",
  //       "N° 1 Peut tenir 15 secondes sans tomber",
  //       "N° 1 Peut tenir 10 secondes sans tomber",
  //       "N° 1 Peut tenir 5 secondes sans tomber",
  //       "N° 1 Ne peut tenir aucune seconde",
  //       "N° 1 Ne s\'est pas essayé",
  //       "N° 1 Essai non conclu"
  //     ],
  //
  //   ),
  //   TestStep(
  //     title: 'Test équilibre N°2',
  //     metadata: [
  //       "N° 2 Peut tenir 60 secondes sans tomber",
  //       "N° 2 Peut tenir 50 secondes sans tomber",
  //       "N° 2 Peut tenir 45 secondes sans tomber",
  //       "N° 2 Peut tenir 30 secondes sans tomber",
  //       "N° 2 Peut tenir 20 secondes sans tomber",
  //       "N° 2 Peut tenir 15 secondes sans tomber",
  //       "N° 2 Peut tenir 10 secondes sans tomber",
  //       "N° 2 Peut tenir 5 secondes sans tomber",
  //       "N° 2 Ne peut tenir aucune seconde",
  //       "N° 2 Ne s\'est pas essayé",
  //       "N° 2 Essai non conclu"
  //     ],
  //   ),
  //   TestStep(
  //     title: 'Test équilibre N°3',
  //     metadata: [
  //       "N°3 Peut tenir 60 secondes sans tomber",
  //       "N°3 Peut tenir 50 secondes sans tomber",
  //       "N°3 Peut tenir 45 secondes sans tomber",
  //       "N°3 Peut tenir 30 secondes sans tomber",
  //       "N°3 Peut tenir 20 secondes sans tomber",
  //       "N°3 Peut tenir 15 secondes sans tomber",
  //       "N°3 Peut tenir 10 secondes sans tomber",
  //       "N°3 Peut tenir 5 secondes sans tomber",
  //       "N°3 Ne peut tenir aucune seconde",
  //       "N°3 Ne s\'est pas essayé",
  //       "N°3 Essai non conclu",
  //     ],
  //   ),
  //   TestStep(
  //     title: 'Test équilibre N°4',
  //     metadata: [
  //       "N° 4 Peut tenir 60 secondes sans tomber",
  //       "N° 4 Peut tenir 50 secondes sans tomber",
  //       "N° 4 Peut tenir 45 secondes sans tomber",
  //       "N° 4 Peut tenir 30 secondes sans tomber",
  //       "Peut tenir 20 secondes sans tomber",
  //       "Peut tenir 15 secondes sans tomber",
  //       "Peut tenir 10 secondes sans tomber",
  //       "Peut tenir 5 secondes sans tomber",
  //       "Ne peut tenir aucune seconde",
  //       "Ne s\'est pas essayé",
  //       "Essai non conclu",
  //     ],
  //   ),
  //   TestStep(
  //     title: 'Test équilibre N°5',
  //     metadata: [
  //       "Peut tenir 60 secondes sans tomber",
  //       "Peut tenir 50 secondes sans tomber",
  //       "Peut tenir 45 secondes sans tomber",
  //       "Peut tenir 30 secondes sans tomber",
  //       "Peut tenir 20 secondes sans tomber",
  //       "Peut tenir 15 secondes sans tomber",
  //       "Peut tenir 10 secondes sans tomber",
  //       "Peut tenir 5 secondes sans tomber",
  //       "Ne peut tenir aucune seconde",
  //       "Ne s\'est pas essayé",
  //       "Essai non conclu",
  //     ],
  //   ),
  //   TestStep(
  //     title: 'Test équilibre N°6',
  //     metadata: [
  //       "Peut tenir 60 secondes sans tomber",
  //       "Peut tenir 50 secondes sans tomber",
  //       "Peut tenir 45 secondes sans tomber",
  //       "Peut tenir 30 secondes sans tomber",
  //       "Peut tenir 20 secondes sans tomber",
  //       "Peut tenir 15 secondes sans tomber",
  //       "Peut tenir 10 secondes sans tomber",
  //       "Peut tenir 5 secondes sans tomber",
  //       "Ne peut tenir aucune seconde",
  //       "Ne s\'est pas essayé",
  //       "Essai non conclu",
  //     ],
  //   ),
  // ];

}
