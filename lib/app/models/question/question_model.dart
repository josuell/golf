import 'package:inside_golf_mobile/app/models/question/objective_improvement_response.dart';
import 'package:inside_golf_mobile/app/models/question/objectives_model.dart';
import 'package:inside_golf_mobile/app/models/question/question_parameters_model.dart';

class QuestionModel {
  List<QuestionObjectivesModel>? objectives = [];
  List<double>? hcp;
  Map<String, dynamic>? trainingDay;
  Map<String, dynamic>? trainingTimeValue;
  Map<String, dynamic>? improvementTechnic;
  Map<String, dynamic>? improvementPhysic;
  List<int>? improvementPhysicValue;
  Map<String, dynamic>? improvementTactic;
  Map<String, dynamic>? improvementMental;
  SectionParametersModel? questionParameters;
  bool? isAnsweredQuestion;

  QuestionModel({
    this.objectives,
    this.hcp,
    this.trainingDay,
    this.trainingTimeValue,
    this.improvementTechnic,
    this.improvementPhysic,
    this.improvementPhysicValue,
    this.improvementTactic,
    this.improvementMental,
    this.isAnsweredQuestion,
  });

  QuestionModel.fromJson(Map<String, dynamic> json) {
    objectives = (json['objectives'] as List).map((json) => QuestionObjectivesModel.fromJson(json)).toList();
    if (json['hcp'] != null) {
      hcp = [];
      json['hcp'].forEach((v) {
        double value = double.parse(v.toString());
        hcp!.add(value);
      });
    }
    trainingDay = json['trainingTime'];
    trainingTimeValue = json['trainingTimeValue'];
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
    questionParameters = SectionParametersModel.fromJson(json['questionParameters']);
    isAnsweredQuestion = json['isAnsweredQuestion'] ?? true;
  }

  static Map<String, dynamic> toJson({
    int objectif = 0,
    double hcp = 0,
    Map<String, int>? trainingTime,
    List<ObjectiveImprovementResponse>? objectiveImprovement,
    List<int>? technic,
    List<int>? tactic,
    Map<String, int>? physic,
    List<int>? mental,
  }) {
    final Map<String, dynamic> data = {};

    data["objectif"] = objectif;
    data["hcp"] = hcp;
    data["trainingTime"] = trainingTime;
    data["gameSector"] = _gameSectorToJson(objectiveImprovement!);
    data["technic"] = technic;
    data["tactic"] = tactic;
    data["physic"] = physic;
    data["mental"] = mental;
    return data;
  }

  static Map<String, int> _gameSectorToJson(List<ObjectiveImprovementResponse> objectiveImprovement) {
    Map<String, int> gameSector = {};
    for (var element in objectiveImprovement) {
      gameSector.addAll({
        element.gameSectorID.toString(): element.responseImprovementID,
      });
    }
    return gameSector;
  }
}
