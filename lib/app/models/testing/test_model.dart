
import 'package:inside_golf_mobile/app/models/testing/situation_model.dart';
import 'package:inside_golf_mobile/app/models/testing/type_question_model.dart';

import 'course_type_model.dart';

class TestModel{
   String name;
   String? urlVideo;
   double hcp;
   int totalPoint;
   int totalCoup;
   List<TypeQuestionModel> questions;
   List<SituationModel>? situations;
   List<LevelModel>? level;
   LevelModel? levelChoosen;
   SituationModel? situationChoosen;

   TestModel(this.name,this.questions,{this.situations,this.urlVideo,this.level,this.hcp=0,this.totalCoup=0,this.totalPoint=0});
}