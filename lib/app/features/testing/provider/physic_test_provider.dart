import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/features/testing/service/physic_service/physic_service.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/test_step.dart';

class PhysicTestProvider with ChangeNotifier{
  List<TestStep> physics=[];
  bool? showSpeedDetail;
  bool isLoading = false;
  bool hasError = false;
  final PhysicService testService = PhysicService();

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

  Future<void> getPhysicList() async {
    try {
      changeLoading(true);
      physics = await testService.getAllStepList();
    } on Exception catch (e) {
      throw Exception(e);
    } finally {
      changeLoading(false);
    }
  }

}