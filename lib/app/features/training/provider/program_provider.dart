import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/program/program_service.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/step_video_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_model.dart';

class ProgramProvider with ChangeNotifier {
  final ProgramService _service = ProgramService();

  bool isOnLoading = false;
  bool hasError = false;
  String errorMessage = "";
  List<ProgramModel> programs = [];
  Map<String, dynamic> stepPrograms = {};
  ProgramModel defaultProgram = ProgramModel(
    id: 0,
    name: "Program",
    imageUrl: "",
    specifications: [],
  );

  void changeLoading(bool loading) {
    isOnLoading = loading;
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

  Future<void> getAllPrograms() async {
    try {
      changeLoading(true);
      programs = await _service.getAllPrograms();
    } catch (error) {
      setErrorValue(hasError: true);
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
      setErrorValue(hasError: true);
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
      setErrorValue(hasError: true);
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
      setErrorValue(hasError: true);
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<dynamic> patchVideoStep(StepVideoModel videoPlan) async {
    try {
      changeLoading(true);
      videoPlan =
          await _service.patchVideoToCompleted(videoUuId: videoPlan.uuid);
    } catch (error) {
      setErrorValue(hasError: true);
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }
}
