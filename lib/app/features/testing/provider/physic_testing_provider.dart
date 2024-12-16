import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_service.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_report.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/test_step.dart';

class PhysicTestingProvider with ChangeNotifier{
  late PhysicModel tests;
  List<TestStep> stepList = [];
  bool? showSpeedDetail;
  bool isLoading = false;
  bool hasError = false;
  final PhysicService physicService = PhysicService();
  PhysicReport? physicReport;

  void showTheSpeedDetail() {
    showSpeedDetail = true;
    notifyListeners();
  }

  resetErrorValue() => hasError = !hasError;

  hideTheSpeedDetail() {
    showSpeedDetail = null;
    notifyListeners();
  }
  setLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  startLoading() => setLoading(true);

  stopLoading() => setLoading(false);

  Future<void> getStepListBySkill(String skillName) async {
    try {
      startLoading();
      stepList = await physicService.getStepListBySkill(skillName);
    } on Exception catch (e) {
      throw Exception(e);
    } finally {
      stopLoading();
    }
  }

  Future<void> getSkillList() async {
    try {
      startLoading();
      tests = (await physicService.getAllStepList())!;
    } on Exception catch (e) {
      throw Exception(e);
    } finally {
      stopLoading();
    }
  }

  Future<void> saveTesting(List<TestStep> testSteps, String skillName) async {
    try {
      startLoading();
      physicReport = await physicService.saveTesting(testSteps, skillName);
    } catch (e) {
      hasError = true;
      rethrow;
    } finally {
      stopLoading();
    }
  }

  setPhysicReport(PhysicReport report) {
// Example JSON
    String jsonString = '''{
  "reportAverageInPercent": 20,
  "proTips": {
    "imageUrl": "/uploads/telechargement-1-png-1733821285",
    "tips": "Vous êtes un joueur souple, cependant vous pourrez améliorer certaine rotation....",
    "name": "Fred"
  },
  "casesResult": [
    {

      "imageUrl": "/uploads/coaching-png-1733399843",
      "title": "Test équilibre N°1",
      "testName": "Se tenir debout les pieds ensemble avec les yeux fermés",
      "percentage": 30
    },
    {
      "imageUrl": "/uploads/chipping-png-1733399843",
      "title": "Test équilibre N°2",
      "testName": "Faites un tour complet de 180° et arrêtez puis, faites un autre tour complet de l’autre côté. (3 tours et revenir face et 5 tour max)",
      "percentage": 30
    },
    {
      "imageUrl": "/uploads/bunker2-png-1733399843",
      "title": "Test équilibre N°3",
      "testName": "Tenez‐vous sur une jambe le plus longtemps possible, sans prendre appui ou reposer le pieds au sol",
      "percentage": 0
    },
    {
      "imageUrl": "",
      "title": "Test équilibre N°4",
      "testName": "Débout les yeux fermés avec un pied levé",
      "percentage": 0
    },
    {
      "imageUrl": "/uploads/bunker2-png-1733399843",
      "title": "Test équilibre N°5",
      "testName": "Test sur un pieds, planche avant et planche arrière",
      "percentage": 40
    },
    {
      "imageUrl": "/uploads/bunker-png-1733399843",
      "title": "Test équilibre N°6",
      "testName": "Sauter de droite à gauche sur 1 pieds pendant 30 secondes en tenant une pause de stabilité pour relancer le saut suivant.",
      "percentage": 20
    }
  ],
  "recommendation": {
    "uuid": "1ef45a11-5b69-6346-ac69-0b4586ed0cea",
    "imageUrl": "/uploads/images/perfect-chipping-png"
  }
}''';

// Convert JSON to Map
    Map<String, dynamic> jsonMap = jsonDecode(jsonString);

// Create PhysicReport instance from JSON
    //PhysicReport report = PhysicReport.fromJson(jsonMap);
    physicReport = report;

// You can now use 'report' in your application
    print("PHYSIC ${physicReport!.reportAverageInPercent}"); // Output: 20
    print("PHYSIC ${physicReport!.proTips.name}"); // Output: Fred
    print(
        "PHYSIC ${physicReport!.casesResult[0].testName}"); // Output: Se tenir debout les pieds ensemble avec les yeux fermés
  }
}
