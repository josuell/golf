import 'package:inside_golf_mobile/app/models/testing/situation_model.dart';

class OptionModel{
  String nomOption;
  double hcp;
  int totalPoint;
  int totalCoup;
  String url;
  List<SituationModel>? situations;
  SituationModel? situationChoosen;

  OptionModel(this.nomOption,this.url,{this.hcp=0,this.situations,this.totalCoup=0,this.totalPoint=0});
}