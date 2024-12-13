import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_service.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_report.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_level.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_metadata.dart';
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
  List<SpeedMetadata> categories = [];
  List<String> speeds = [];
  double distanceTotal = 0;
  double speed = 0;
  SpeedMetadata? category;

  void showTheSpeedDetail() {
    showSpeedDetail = true;
    notifyListeners();
  }

  resetErrorValue() => hasError = !hasError;

  //setCategories() => categories = speedData!.getCategories();
  setCategories() => categories = speedData!.metaData;

  setCategory(SpeedMetadata category) => this.category = category;

  setDistanceTotal(double distance) => distanceTotal = distanceTotal;

  setSpeedFromString(String speed) => this.speed = double.parse(speed);

  setListSpeeds() {
    speeds = category!.speeds.keys.toList();
  }

  List<String> getListSpeeds() => speeds;

  int getDistanceCarry() => distanceTotal.toInt() - 15;

  int getValueByType(String type) {
    print("type $type");
    String speedKey = speed.toString();
    print("speedKey $speedKey");
    List<SpeedLevel>? speedLevels = category!.speeds[speedKey];
    print("speedLevels $speedLevels");
    SpeedLevel? speedLevel = speedLevels?.firstWhere((level) => level.type == type);
    //double driver = double.parse(speedLevel!.value);
    //print("driver ${speedLevel!.value}");
    //return driver.toInt();
    return 0;
  }

  int getDriverCarry() => getValueByType(PhysicConstants.driverCarryKey);

  int getDriverTotal() => getValueByType(PhysicConstants.driverTotalKey);

  int getIronSeven() => getValueByType(PhysicConstants.ironSevenKey);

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
