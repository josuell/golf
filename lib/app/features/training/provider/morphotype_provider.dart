import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/morphotype/morphotype_service.dart';
import 'package:inside_golf_mobile/app/models/training/morphotype/morphotype_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';

class MorphotypeProvider with ChangeNotifier {
  final MorphotypeService _service = MorphotypeService();

  bool isLoading = false;
  bool hasError = false;
  String errorMessage = "";
  List<MorphotypeCategoryModel> morphotypeCategories = [];
  MorphotypeCategoryModel defaultMorphotypeCategory = MorphotypeCategoryModel(
    title: "Morphotype",
    imageUrl: "",
  );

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

  Future<void> getAllMorphotypeCategories() async {
    try {
      changeLoading(true);
      morphotypeCategories = await _service.getAllMorphotypeCategories();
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
}
