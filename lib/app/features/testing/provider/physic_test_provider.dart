import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/practice_home_model.dart';

class PhysicTestProvider with ChangeNotifier{
  List<PracticeHomeModel> physics=[];
  bool? showSpeedDetail;

  void showTheSpeedDetail() {
    showSpeedDetail = true;
    notifyListeners();
  }

  void hideTheSpeedDetail() {
    showSpeedDetail = null;
    notifyListeners();
  }
}