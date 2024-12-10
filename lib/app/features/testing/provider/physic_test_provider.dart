import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_service.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/test_step.dart';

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

  resetErrorValue() {
    hasError = !hasError;
  }

  void hideTheSpeedDetail() {
    showSpeedDetail = null;
    notifyListeners();
  }

  changeLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  Future<void> getStepListBySkill(String skillName) async {
    try {
      changeLoading(true);
      stepList = await physicService.getStepListBySkill(skillName);
    } on Exception catch (e) {
      throw Exception(e);
    } finally {
      changeLoading(false);
    }
  }
}
