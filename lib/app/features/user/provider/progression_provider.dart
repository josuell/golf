import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/user/service/progression/progression_service.dart';
import 'package:inside_golf_mobile/app/models/progression/objective_model.dart';
import 'package:inside_golf_mobile/app/models/progression/progression_note_model.dart';

class ProgressionProvider with ChangeNotifier {
  bool isLoading = false;
  String errorMessage = "";
  bool hasError = false;
  final ProgressionService _service = ProgressionService();

  ObjectiveModel objectiveModel = ObjectiveModel();

  List<ProgressionNoteModel> progressionNoteList = [];
  void setError(bool hasError) {
    this.hasError = hasError;
    notifyListeners();
  }

  void onLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  Future<void> getNote(GameSector sector) async {
    try {
      onLoading(true);
      var progression = await _service.getNote(sector);
      progressionNoteList = progression;
      notifyListeners();
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> sendNote(
    FormData data, {
    bool fetchError = true,
  }) async {
    try {
      onLoading(true);
      await _service.sendNote(data);
      notifyListeners();
    } catch (error) {
      if (fetchError) {
        hasError = true;
      }
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> deleteAudioNote(String uuid) async {
    try {
      onLoading(true);
      await _service.deleteAudioNote(uuid);
      notifyListeners();
    } catch (error) {
      hasError = true;
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> deleteVideoNote(String uuid, String noteUuid) async {
    try {
      onLoading(true);
      await _service.deleteVideoNote(uuid, noteUuid);
      notifyListeners();
    } catch (error) {
      hasError = true;
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> getObjective() async {
    try {
      onLoading(true);
      var result = await _service.getObjectives();
      objectiveModel = result;
      notifyListeners();
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> changeObjective({
    required int idObjective,
    required String value,
    bool fetchError = true,
  }) async {
    try {
      onLoading(true);
      await _service.changeObjective(idObjective);
      objectiveModel.setId = idObjective;
      objectiveModel.setValue = value;
      notifyListeners();
    } catch (error) {
      if (fetchError) {
        hasError = true;
      }
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }
}
