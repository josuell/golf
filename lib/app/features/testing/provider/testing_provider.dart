import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/testing/service/testing_service.dart';
import 'package:inside_golf_mobile/app/models/testing/testing_model.dart';

import '../../../models/testing/test_model.dart';

class TestingProvider with ChangeNotifier {
  late TestModel testing;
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
      testing = await testService.getParamaterTest(nameTest);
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
