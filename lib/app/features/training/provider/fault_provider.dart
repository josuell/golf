import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/fault/fault_service.dart';
import 'package:inside_golf_mobile/app/models/training/faults/fault_details.dart';
import 'package:inside_golf_mobile/app/models/training/faults/faults_general_parameter_model.dart';

class FoulProvider with ChangeNotifier {
  bool onLoading = false;
  bool hasError = false;
  String errorMessage = "";
  FaultGeneralParameterModel? foulGeneralParameter;
  final FaultService _service = FaultService();
  late FaultDetailsModel faultDetailsData;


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

  Future<void> getTrainingFoul() async {
    try {
      changeLoading(true);
      foulGeneralParameter = await _service.getTrainingFaults();
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getTrainingFaultDetails(FaultDetailsModel faultId) async {
    try{
      changeLoading(true);
      faultDetailsData = await _service.getTrainingFaultDetails(faultId.id);
    }catch(error){
      setErrorValue(hasError: true);
      throw Exception(error);
    }finally {
      changeLoading(false);
    }
  }
}
