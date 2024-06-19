import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/fault/training_fault_service.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_details.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_faults_parameter_model.dart';

class TrainingFaultProvider with ChangeNotifier {
  bool onLoading = false;
  bool hasError = false;
  String errorMessage = "";
  TrainingFaultParameterModel? foulGeneralParameter;
  final FaultService _service = FaultService();
  TrainingFaultDetailsModel? faultDetailsData;

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  changeLoading(bool onLoading) {
    this.onLoading = onLoading;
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
      foulGeneralParameter = await _service.getTrainingFaults();
    } catch (error) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getTrainingFaultDetails(
      {required TrainingFaultModel faultId}) async {
    try {
      changeLoading(true);
      faultDetailsData =
          await _service.getTrainingFaultDetails(faultId: faultId.id);
    } catch (error) {
      setErrorValue(hasError: true);
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }
}
