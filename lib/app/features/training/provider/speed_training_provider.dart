import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/training_service.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training_model.dart';

class SpeedTrainingProvider with ChangeNotifier {
  final TrainingService _service = TrainingService();

  bool onLoading = false;
  List<SpeedTraining> speedTrainings = [];
  changeLoader(bool loading) {
    onLoading = loading;
    notifyListeners();
  }

  Future<void> getSpeedTrainings() async {
    try {
      changeLoader(true);
      speedTrainings = await _service.getSpeedTrainings();
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoader(false);
    }
  }

  Future<void> getSubThemes({required SpeedTraining speedTraining}) async {
    try {
      changeLoader(true);
      speedTraining.subThemes =
          await _service.getSubThemes(speedTrainingId: speedTraining.id);
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoader(false);
    }
  }

  Future<void> getIssues({required SpeedTrainingSubThemeModel subTheme}) async {
    try {
      changeLoader(true);
      subTheme.issues = await _service.getIssues(subThemeId: subTheme.id);
    } catch (e) {
      throw Exception(e);
    } finally {
      changeLoader(false);
    }
  }

  Future<void> getIssueDetails({required IssueModel issue}) async {
    try {
      changeLoader(true);
      issue.details = await _service.getIssueDetails(issue: issue.id);
    } catch (e) {
      throw Exception(e);
    } finally {
      changeLoader(false);
    }
  }
}
