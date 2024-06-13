import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/morphotypes/morphotypes_service.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/category_model.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_model.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/trajectory_model.dart';

class MorphotypesProvider with ChangeNotifier {
  bool onLoading = false;
  final MorphotypesService _service = MorphotypesService();
  List<MorphotypeCategoryModel> categories = [];

  MorphotypeCategoryModel defaultMorphotypeCategory = MorphotypeCategoryModel(
    id: 0,
    title: "Morphotype",
    imageUrl: "",
  );

  bool hasError = false;

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  changeLoading(bool onLoading) {
    this.onLoading = onLoading;
    notifyListeners();
  }

  Future<void> getCategories() async {
    try {
      changeLoading(true);
      categories = await _service.getCategories();
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getMorphotypes(
      {required MorphotypeCategoryModel category}) async {
    try {
      changeLoading(true);
      category.morphotypes =
          await _service.getMorphotypes(categoryId: category.id);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getTrajectories({required MorphotypeModel morphotype}) async {
    try {
      changeLoading(true);
      morphotype.trajectories =
          await _service.getTrajectories(morphotypeId: morphotype.id);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getDetails({required TrajectoryModel trajectory}) async {
    try {
      changeLoading(true);
      trajectory.details =
          await _service.getDetails(trajectoryId: trajectory.id);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }
}
