import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/training_service.dart';
import 'package:inside_golf_mobile/app/models/training/program_model.dart';

class ProgramProvider with ChangeNotifier {
  final TrainingService _service = TrainingService();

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
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getSubPrograms(ProgramModel programModel) async {
    try {
      changeLoading(true);
      programModel.subPrograms =
          await _service.getSubProgram(programId: programModel.id);
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getSubProgramDetails(SubProgramModel subProgramModel) async {
    try {
      changeLoading(true);
      subProgramModel.details =
          await _service.getSubProgramDetails(subProgramId: subProgramModel.id);
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getCompletePlan(SubProgramModel subProgramModel) async {
    try {
      changeLoading(true);
      subProgramModel.plans =
          await _service.getCompletePlan(programId: subProgramModel.id);
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }
}
