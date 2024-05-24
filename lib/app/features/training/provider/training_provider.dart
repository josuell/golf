import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/training_service.dart';
import 'package:inside_golf_mobile/app/models/training/program_model.dart';

class TrainingProvider with ChangeNotifier {
  TrainingService _service = TrainingService();

  bool isOnLoading = false;
  List<ProgramModel> programs = [];

  void changeLoading(bool loading) {
    isOnLoading = loading;
    notifyListeners();
  }

  Future<void> getAllPrograms() async {
    try {
      changeLoading(true);
      programs = await _service.getAllPrograms();
      notifyListeners();
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }
}
