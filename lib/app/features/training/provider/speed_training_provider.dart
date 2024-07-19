import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/speed_training/speed_training_service.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/issue_model.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_model.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_sub_theme_model.dart';

class SpeedTrainingProvider with ChangeNotifier {
  final SpeedTrainingService _service = SpeedTrainingService();

  bool isLoading = false;
  List<SpeedTrainingModel> speedTrainings = [];
  SpeedTrainingModel defaultSpeedTrainings = SpeedTrainingModel(
    id: 0,
    uuid: "",
    imageUrl: "",
    title: "Title",
    isActive: false,
  );

  bool hasError = false;

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  changeLoader(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  Future<void> getSpeedTrainings() async {
    try {
      changeLoader(true);
      speedTrainings = await _service.getSpeedTrainings();
    } catch (error) {
      hasError = true;
    } finally {
      changeLoader(false);
    }
  }

  Future<void> getSubThemes({required SpeedTrainingModel speedTraining}) async {
    try {
      changeLoader(true);
      speedTraining.subThemes =
          await _service.getSubThemes(speedTrainingUuid: speedTraining.uuid);
    } catch (error) {
      hasError = true;
    } finally {
      changeLoader(false);
    }
  }

  Future<void> getIssues({required SpeedTrainingSubThemeModel subTheme}) async {
    try {
      changeLoader(true);
      subTheme.issues = await _service.getIssues(subThemeUuid: subTheme.uuid);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoader(false);
    }
  }

  Future<void> getIssueDetails({required IssueModel issue}) async {
    try {
      changeLoader(true);
      issue.details = await _service.getIssueDetails(issueUuid: issue.id);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoader(false);
    }
  }
}
