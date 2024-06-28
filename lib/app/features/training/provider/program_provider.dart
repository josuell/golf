import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/program/program_service.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/step_video_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_details_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_model.dart';
import 'package:path_provider/path_provider.dart';

class ProgramProvider with ChangeNotifier {
  final ProgramService _service = ProgramService();

  bool isLoading = false;
  bool hasError = false;
  String errorMessage = "";
  List<ProgramModel> programs = [];
  Map<String, dynamic> stepPrograms = {};
  final Random _random = Random();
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

  Map<int, String> temporaryFiles = {};
  Map<String, dynamic> responseAcquiredVideo = {};

  void changeLoading(bool loading) {
    isLoading = loading;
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

  // Future<void>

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
      programsFromSearch.clear();
      programsFromSearch = programs;
      programsFromSearch.clear();
      programsFromSearch = programs;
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
      subProgramsFromSearch.clear();
      subProgramsFromSearch = subPrograms;
      subProgramsFromSearch.clear();
      subProgramsFromSearch = subPrograms;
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

  Future<String> _getRandomPath(String path) async {
    final random = _random.nextInt(10000000);
    var file = File("$path/$random");
    if (await file.exists()) {
      return _getRandomPath(path);
    }

    return "$path/$random";
  }

  Future<String?> trainingSheetPath({required int stepPlanId}) async {
    try {
      changeLoading(true);
      if (temporaryFiles.containsKey(stepPlanId)) {
        return temporaryFiles[stepPlanId];
      }
      var cacheDir = await getTemporaryDirectory();
      String savePath = await _getRandomPath(cacheDir.path);
      await _service.getSheet(stepPlanId: stepPlanId, path: savePath);
      temporaryFiles[stepPlanId] = savePath;
      return savePath;
    } catch (e) {
      hasError = true;
      throw Exception(e);
    } finally {
      changeLoading(false);
    }
  }

  Future<dynamic> makeVideoAcquired(
      String videoUuId, Map<String, dynamic> params) async {
    try {
      changeLoading(true);
      responseAcquiredVideo = await _service.makeVideoAcquired(
          videoUuId: videoUuId, params: params);
      getAllPrograms();
      return responseAcquiredVideo;
    } catch (e) {
      hasError = true;
      throw Exception(e);
    } finally {
      changeLoading(false);
    }
  }
}
