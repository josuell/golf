import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/training_fault/training_fault_service.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_details.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_params_model.dart';

class TrainingFaultProvider with ChangeNotifier {
  bool isLoading = false;
  bool hasError = false;
  String errorMessage = "";
  TrainingFaultParamsModel trainingFaultParams = TrainingFaultParamsModel(
    sections: [],
  );
  List<TrainingFaultModel> trainingFaultList = [];
  final FaultService _service = FaultService();
  TrainingFaultDetailsModel trainingFaultDetails = TrainingFaultDetailsModel(
    solutions: [],
  );

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  changeLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  void setErrorValue({
    required bool hasError,
    String? errorMessage = "",
  }) {
    this.hasError = hasError;
    this.errorMessage = errorMessage!;
    notifyListeners();
  }

  Future<void> getTrainingFaults() async {
    try {
      changeLoading(true);
      trainingFaultParams = await _service.getTrainingFaults();
      setTrainingFaultList();
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  void setTrainingFaultList() {
    trainingFaultList.clear();
    for (var section in trainingFaultParams.sections!) {
      for (var fault in section.faults) {
        if (!trainingFaultList.contains(fault)) {
          trainingFaultList.add(fault);
        }
      }
    }
  }

  Future<void> getTrainingFaultDetails(
      {required TrainingFaultModel faultId}) async {
    try {
      changeLoading(true);
      trainingFaultDetails =
          await _service.getTrainingFaultDetails(faultUuid: faultId.uuid!);
    } catch (error) {
      setErrorValue(hasError: true);
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }
}
