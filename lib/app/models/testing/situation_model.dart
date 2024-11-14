import 'course_type_model.dart';

class SituationModel{
  String nameCourse;
List<int>? distance;
List<String>? situationType;
  List<LevelModel>? level;
  LevelModel? levelChoosen;
  int? nbTour;
  SituationModel( this.nameCourse,{this.nbTour,this.situationType,this.distance,this.level,this.levelChoosen});
}