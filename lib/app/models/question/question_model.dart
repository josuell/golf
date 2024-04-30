import 'package:inside_golf_mobile/app/models/question/question_parameters_model.dart';

class QuestionModel {
  Map<String, dynamic>? objectives;
  List<double>? hcp;
  Map<String, dynamic>? trainingDay;
  Map<String, dynamic>? trainingTimeValue;
  Map<String, dynamic>? gameSectorImprovement;
  Map<String, dynamic>? gameSectorImprovementValue;
  Map<String, dynamic>? improvementTechnic;
  Map<String, dynamic>? improvementPhysic;
  List<int>? improvementPhysicValue;
  Map<String, dynamic>? improvementTactic;
  Map<String, dynamic>? improvementMental;
  QuestionParametersModel? questionParameters;
  bool? isAnsweredQuestion;

  QuestionModel(
      {this.objectives,
      this.hcp,
      this.trainingDay,
      this.trainingTimeValue,
      this.gameSectorImprovement,
      this.gameSectorImprovementValue,
      this.improvementTechnic,
      this.improvementPhysic,
      this.improvementPhysicValue,
      this.improvementTactic,
      this.improvementMental});

  QuestionModel.fromJson(Map<String, dynamic> json) {
    objectives = json['objectives'];
    if (json['hcp'] != null) {
      hcp = [];
      json['hcp'].forEach((v) {
        double value = double.parse(v.toString());
        hcp!.add(value);
      });
    }
    trainingDay = json['trainingTime'];
    trainingTimeValue = json['trainingTimeValue'];
    gameSectorImprovement = json['gameSectorImprovement'];
    gameSectorImprovementValue = json['gameSectorImprovementValue'];
    improvementTechnic = json['improvementTechnic'];
    improvementPhysic = json['improvementPhysic'];
    if (json['improvementPhysicValue'] != null) {
      improvementPhysicValue = [];
      json['improvementPhysicValue'].forEach((v) {
        int value = int.parse(v.toString());
        improvementPhysicValue!.add(value);
      });
    }
    improvementTactic = json['improvementTactic'];
    improvementMental = json['improvementMental'];
    questionParameters =
        QuestionParametersModel.fromJson(json['questionParameters']);
    isAnsweredQuestion = json['isAnsweredQuestion'] ?? false;
  }

  static Map<String, dynamic> toJson({
    int objectif = 0,
    double hcp = 0,
    Map<String, int>? trainingTime,
    Map<String, int>? gameSector,
    List<int>? technic,
    List<int>? tactic,
    Map<String, int>? physic,
    List<int>? mental,
  }) {
    final Map<String, dynamic> data = {};
    data["objectif"] = objectif;
    data["hcp"] = hcp;
    data["trainingTime"] = trainingTime;
    data["gameSector"] = gameSector;
    data["technic"] = technic;
    data["tactic"] = tactic;
    data["physic"] = physic;
    data["mental"] = mental;
    return data;
  }
}
