


import 'package:inside_golf_mobile/app/models/testing/putting_point_model.dart';

class ScoreModel{
  String label;
  List<PuttingPointModel> score;
  PuttingPointModel? myScore;


  ScoreModel(this.label, this.score,{this.myScore});
}