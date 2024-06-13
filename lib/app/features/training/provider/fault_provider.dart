import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/fault/fault_service.dart';
import 'package:inside_golf_mobile/app/models/training/faults/faults_general_parameter_model.dart';

class FoulProvider with ChangeNotifier {
  bool onLoading = false;
  FaultGeneralParameterModel? foulGeneralParameter;
  final FaultService _service = FaultService();
  bool hasError = false;

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  changeLoading(bool onLoading) {
    this.onLoading = onLoading;
    notifyListeners();
  }

  Future<void> getTrainingFoul() async {
    try {
      changeLoading(true);
      foulGeneralParameter = await _service.getTrainingFaults();
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }
}
