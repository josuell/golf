import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_service.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_report.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/test_step.dart';

import '../../../models/testing/physic/speed/speed_data.dart';

class PhysicTestingProvider with ChangeNotifier {
  late PhysicModel tests;
  List<TestStep> stepList = [];
  bool? showSpeedDetail;
  bool isLoading = false;
  bool hasError = false;
  final PhysicService physicService = PhysicService();
  PhysicReport? physicReport;
  SpeedData? speedData;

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

  Future<void> getSpeedData() async {
    try {
      startLoading();
      speedData = await physicService.getSpeedData();
      print("SPEED $speedData");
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
}
