import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/testing/service/practice/testing_practice_service.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/practice_home_model.dart';

class TestingPracticeHomeProvider with ChangeNotifier {
  final TestingPracticeService _testService = TestingPracticeService();
  bool isLoading = false;
  bool hasError = false;
  List<PracticeHomeModel> _practiceHomeList = [];
  List<PracticeHomeModel> get practiceHomeList => _practiceHomeList;

  changeLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  Future<void> getPracticeHomeList() async {
    try {
      changeLoading(true);
            _practiceHomeList = await _testService.getPracticeHomeList();
    } on Exception catch (e) {
      throw Exception(e);
    }finally{
      changeLoading(false);
    }
  }
}
