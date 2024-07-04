import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_service.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';

class AddPlanProvider with ChangeNotifier {
  bool isLoading = false;
  final PlanService _planService = PlanService();
  bool hasError = false;
  List<TrainingTimePlanModel> planHours = [];

  changeLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  Future<void> getPlanHours() async {
    try {
      changeLoading(true);
      planHours = await _planService.getTimePlanDuration();
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }
}
