import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_service.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/test_step.dart';

import '../../../models/testing/practice/boost_model.dart';

class PhysicTestProvider with ChangeNotifier {
  List<TestStep> stepList = [];
  bool? showSpeedDetail;
  bool isLoading = false;
  bool hasError = false;
  final PhysicService physicService = PhysicService();

  void showTheSpeedDetail() {
    showSpeedDetail = true;
    notifyListeners();
  }

  resetErrorValue() => hasError = !hasError;

  hideTheSpeedDetail() {
    showSpeedDetail = null;
    notifyListeners();
  }

  setStepList(List<TestStep> steps) => stepList = steps;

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

  Future<void> saveTesting(List<TestStep> testSteps, String skillName) async {
    try {
      startLoading();
      physicService.saveTesting(testSteps, skillName);
    } catch (e) {
      hasError = true;
      rethrow;
    } finally {
      stopLoading();
    }
  }

}
