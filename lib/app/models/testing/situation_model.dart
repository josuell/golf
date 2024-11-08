import 'course_type_model.dart';

class SituationModel{
  String nameCourse;
List<int>? distance;
  List<LevelModel>? level;
  LevelModel? levelChoosen;
  SituationModel( this.nameCourse,{this.distance,this.level,this.levelChoosen});
}