import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/testing/service/testing_service.dart';

import '../../../models/testing/test_model.dart';

class TestingProvider with ChangeNotifier {
   TestModel? executedTest;
  bool isLoading = false;
  bool hasError = false;
  final TestingService testService = TestingService();

  changeLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  Future<void> getTest(String nameTest)async{
    try{
    changeLoading(true);
      executedTest = await testService.getParamaterTest(nameTest);
    }catch(e){
      hasError = true;
      throw Exception(e);
    }
    finally{
      changeLoading(false);
    }
  }

  resetErrorValue(){
    hasError = !hasError;
  }
}
