import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/program/program_service.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/step_video_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_details_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_model.dart';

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

  List<ProgramModel> programsFromSearch = [];
  List<SubProgramModel> subProgramsFromSearch = [];

  List<SubProgramModel> subPrograms = [];
  SubProgramDetails? subProgramDetails;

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

  void searchPrograms(String value) {
    programsFromSearch = programs
        .where(
          (element) => element.name.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    notifyListeners();
  }

  Future<void> getAllPrograms() async {
    try {
      changeLoading(true);
      programs = await _service.getAllPrograms();
    } catch (error) {
      setErrorValue(hasError: true);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getSubPrograms(ProgramModel programModel) async {
    try {
      changeLoading(true);
      subPrograms = await _service.getSubProgram(programId: programModel.id);
      programModel.subPrograms = subPrograms;
    } catch (error) {
      setErrorValue(hasError: true);
    } finally {
      changeLoading(false);
    }
  }

  void searchSubPrograms(String value) {
    subProgramsFromSearch = subPrograms
        .where(
          (element) => element.name.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    notifyListeners();
  }

  Future<void> getSubProgramDetails(int id) async {
    try {
      changeLoading(true);
      subProgramDetails = await _service.getSubProgramDetails(subProgramId: id);
    } catch (error) {
      setErrorValue(hasError: true);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getCompletePlan(SubProgramDetails details) async {
    try {
      changeLoading(true);
      details.plans = await _service.getCompletePlan(programId: details.id!);
    } catch (error) {
      setErrorValue(hasError: true);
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
