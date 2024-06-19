import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/training/service/custom_section/custom_section_service.dart';
import 'package:inside_golf_mobile/app/models/training/customSection/custom_section_model.dart';

class CustomSectionProvider with ChangeNotifier {
  final CustomSectionService _customSectionService = CustomSectionService();
  bool onLoading = false;
  bool hasError = false;
  String errorMessage = "";
  List<dynamic> customSectionList = [];

  changeLoading(bool onLoading) {
    this.onLoading = onLoading;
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

  Future<void> getCustmSectionList() async {
    try {
      changeLoading(true);
      customSectionList = await _customSectionService.getCustomSections();
    } catch (error) {
      throw Exception(error);
    } finally {
      changeLoading(false);
    }
  }


  // Future<>
}
