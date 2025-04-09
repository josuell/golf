import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/program/program_service.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/step_video_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_details_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_model.dart';
import 'package:path_provider/path_provider.dart';

import '../../../models/testing/practice/recommendation-model.dart';

class ProgramProvider with ChangeNotifier {
  final ProgramService _service = ProgramService();

  bool isLoading = false;
  bool hasError = false;
  String errorMessage = "";
  List<ProgramModel> programs = [];
  List<ProgramStepPlanModel> stepPrograms = [];
  final Random _random = Random();
  ProgramModel defaultProgram = ProgramModel(
    id: 0,
    name: "Program",
    imageUrl: "",
    specifications: [],
    uuid: "",
  );

  List<ProgramModel> programsFromSearch = [];
  List<SubProgramModel> subProgramsFromSearch = [];

  List<SubProgramModel> subPrograms = [];
  SubProgramDetailsModel? subProgramDetails;

  Map<int, String> temporaryFiles = {};
  Map<String, dynamic> responseAcquiredVideo = {};

  void changeLoading(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  Future<void> changeProgramFromTest(List<RecommendationModel> program) async {
    programsFromSearch.clear();
    for (var recommendationProgram in program) {
      programs.add(ProgramModel(
          id: recommendationProgram.id!,
          name: recommendationProgram.name!,
          imageUrl: recommendationProgram.imageUrl,
          specifications: recommendationProgram.specifications!,
          uuid: recommendationProgram.uuid));
    }
    programsFromSearch = programs;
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
    } catch (error) {
      isLoading = false;
      setErrorValue(hasError: true);
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getSubPrograms(ProgramModel programModel) async {
    try {
      changeLoading(true);
      subPrograms = await _service.getSubProgram(programUuid: programModel.uuid);
      programModel.subPrograms = subPrograms;
      subProgramsFromSearch.clear();
      subProgramsFromSearch = subPrograms;
    } catch (error) {
      isLoading = false;
      setErrorValue(hasError: true);
      throw Exception(error);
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

  Future<void> getSubProgramDetails(String uuid) async {
    try {
      changeLoading(true);
      subProgramDetails = await _service.getSubProgramDetails(subProgramUuid: uuid);
    } catch (error) {
      subProgramDetails = null;
      isLoading = false;
      setErrorValue(hasError: true);
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getCompletePlan(SubProgramDetailsModel details) async {
    try {
      changeLoading(true);
      details.plans = await _service.getCompletePlan(programUuid: details.uuid!);
    } catch (error) {
      isLoading = false;
      setErrorValue(hasError: true);
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getStepProgramList({required String stepUuid}) async {
    try {
      changeLoading(true);
      stepPrograms = await _service.getStepProgramList(programUuid: stepUuid);
    } catch (error) {
      isLoading = false;
      setErrorValue(hasError: true);
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }

  Future<dynamic> patchVideoStep(StepVideoModel videoPlan) async {
    try {
      changeLoading(true);
      videoPlan = await _service.patchVideoToCompleted(videoUuId: videoPlan.uuid);
    } catch (error) {
      isLoading = false;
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

  Future<void> changeVideAcquiredValue({required StepVideoModel video, bool? isAcquired = false}) async {
    try {
      changeLoading(true);
      responseAcquiredVideo = await _service.makeVideoAcquired(
        videoUuId: video.uuid,
        isAcquired: isAcquired!,
      );
    } catch (e) {
      isLoading = false;
      setErrorValue(hasError: true);
      throw Exception(e);
    } finally {
      changeLoading(false);
    }
  }
}
