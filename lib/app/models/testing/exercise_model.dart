import 'package:inside_golf_mobile/app/models/testing/type_question_model.dart';

class ExerciseModel{

  String titleExercise;
  bool isMiseEnJeu;
  List<TypeQuestionModel> questions;

  ExerciseModel(this.titleExercise,this.questions,this.isMiseEnJeu,);
}