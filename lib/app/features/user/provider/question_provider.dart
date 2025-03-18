import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/shared_preference_key.dart';
import 'package:inside_golf_mobile/app/features/user/service/question/question_service.dart';
import 'package:inside_golf_mobile/app/models/question/objective_improvement_response.dart';
import 'package:inside_golf_mobile/app/models/question/objectives_model.dart';
import 'package:inside_golf_mobile/app/models/question/question_model.dart';
import 'package:inside_golf_mobile/utils/shared_preference_utils.dart';

class QuestionProvider with ChangeNotifier {
  QuestionModel? questionModel;
  QuestionService userService = QuestionService();
  bool isLoading = false;
  String errorMessage = "";
  bool onFetchQuestionError = false;

  List<ObjectiveImprovementModel> objectifImprovement = [];

  int objectifResponse = -1;
  double hcpResponse = 1;
  List<String> trainingDayResponse = [];
  Map<String, int> trainingTimeResponse = {};
  Map<String, int> trainingTimeHomeResponse = {};
  List<ObjectiveImprovementResponse> objectiveImprovementResponse = [];
  List<int> technicResponse = [];
  List<int> tacticResponse = [];
  Map<String, int> physicResponse = {};
  List<int> mentalResponse = [];

  String welcomeVideoUrl = "";

  void onLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  void resetErrorState() {
    onFetchQuestionError = false;
    notifyListeners();
  }

  void resetQuestion() {
    objectifResponse = -1;
    hcpResponse = 1;
    trainingDayResponse = [];
    trainingTimeResponse = {};
    trainingTimeHomeResponse = {"8": 1};
    objectiveImprovementResponse = [];
    technicResponse = [];
    tacticResponse = [];
    physicResponse = {"1": 1, "2": 1, "3": 1, "4": 1, "5": 1};
    mentalResponse = [];
    notifyListeners();
  }

  Future<void> getQuestion() async {
    try {
      onLoading(true);
      bool isKeyExist = await SharedPreferencesUtils.instance.isKeyExist(SharedPreferenceKey.isQuestionAnswered);
      if (!isKeyExist) {
        await fetchQuestionFromServer();
      } else {
        await fetchHcpListFromCache();
      }
      onLoading(false);
    } catch (e) {
      onFetchQuestionError = true;
      onLoading(false);
    }
  }

  Future<void> fetchQuestionFromServer() async {
    try {
      QuestionModel question = await userService.getQuestion();
      questionModel = question;
      await SharedPreferencesUtils.instance.setStringValue(SharedPreferenceKey.hcpList, json.encode(question.hcp));
    } catch (e) {
      rethrow;
    }
  }

  Future<void> fetchHcpListFromCache() async {
    try {
      bool isHcpListExist = await SharedPreferencesUtils.instance.isKeyExist(SharedPreferenceKey.hcpList);
      if (!isHcpListExist) {
        await fetchQuestionFromServer();
      }
      dynamic hcpDynamic = await SharedPreferencesUtils.instance.getStringValue(SharedPreferenceKey.hcpList);
      List<double> hcpList = (json.decode(hcpDynamic) as List).map((element) => double.parse(element.toString())).toList();
      questionModel = QuestionModel(isAnsweredQuestion: true, hcp: hcpList);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> postQuestionResponse() async {
    try {
      onLoading(true);
      Map<String, int> trainingTime = {};
      trainingTime.addAll(trainingTimeResponse);
      trainingTime.addAll(trainingTimeHomeResponse);
      Map<String, dynamic> data = QuestionModel.toJson(
        objectif: objectifResponse,
        hcp: hcpResponse,
        trainingTime: trainingTime,
        objectiveImprovement: objectiveImprovementResponse,
        technic: technicResponse,
        physic: physicResponse,
        tactic: tacticResponse,
        mental: mentalResponse,
      );
      welcomeVideoUrl = await userService.postQuestion(data);
      await SharedPreferencesUtils.instance.setBooleanValue(SharedPreferenceKey.isQuestionAnswered, true);
      resetQuestion();
    } catch (e) {
      throw Exception();
    } finally {
      onLoading(false);
    }
  }

  void setObjectifResponse(int response, List<ObjectiveImprovementModel> improvement) {
    objectifResponse = response;
    objectifImprovement = improvement;
    trainingTimeHomeResponse = {"8": questionModel!.trainingTimeValue!.length};
    setObjectiveImprovementDefaultValue(improvement);
    setPhysiqueImprovementDefaultValue();
    notifyListeners();
  }

  void setObjectiveImprovementDefaultValue(List<ObjectiveImprovementModel> improvement) {
    objectiveImprovementResponse = [];
    for (var element in improvement) {
      if (element.improvementType!.isNotEmpty) {
        objectiveImprovementResponse.add(
          ObjectiveImprovementResponse(
            gameSectorID: element.id!,
            responseImprovementID: element.improvementType!.first.id,
          ),
        );
      }
    }
  }

  void setPhysiqueImprovementDefaultValue() {
    physicResponse = {};
    for (var element in questionModel!.improvementPhysic!.entries) {
      physicResponse.addAll(
        {element.key: 1},
      );
    }
  }

  void setHcpResponse(double response) {
    hcpResponse = response;
    notifyListeners();
  }

  void setTrainingDayResponse(String response) {
    Map<String, int> trainingTimeTemp = trainingTimeResponse;
    if (trainingDayResponse.contains(response)) {
      trainingDayResponse.remove(response);
      trainingTimeTemp.removeWhere((key, value) => (key == response));
    } else {
      trainingDayResponse.add(response);
      trainingTimeTemp.addAll({response: 1});
    }
    List<MapEntry<String, int>> entries = trainingTimeTemp.entries.toList();
    entries.sort(
      (a, b) => a.key.compareTo(b.key),
    );

    trainingTimeResponse = Map.fromEntries(entries);
    notifyListeners();
  }

  void setTrainingTimeResponse(int index, int response) {
    trainingTimeResponse[trainingTimeResponse.keys.elementAt(index)] = response;
    notifyListeners();
  }

  void setTrainingTimeHomeResponse(int dropIndex) {
    trainingTimeHomeResponse["8"] = dropIndex;
    notifyListeners();
  }

  void setObjectiveImprovementResponse(int objectiveImpID, ImprovementTypeModel response) {
    for (var i = 0; i < objectiveImprovementResponse.length; i++) {
      if (objectiveImprovementResponse[i].gameSectorID == objectiveImpID) {
        objectiveImprovementResponse[i].setParameters = ObjectiveImprovementResponse(
          gameSectorID: objectiveImpID,
          responseImprovementID: response.id,
        );
      }
      notifyListeners();
    }
  }

  void setTechnicResponse(int response) {
    if (technicResponse.contains(response)) {
      technicResponse.remove(response);
    } else {
      technicResponse.add(response);
    }
    notifyListeners();
  }

  void setTacticResponse(int response) {
    if (tacticResponse.contains(response)) {
      tacticResponse.remove(response);
    } else {
      tacticResponse.add(response);
    }
    notifyListeners();
  }

  void setPhysicResponse(int index, response) {
    physicResponse[physicResponse.keys.elementAt(index)] = response;
    notifyListeners();
  }

  void setMentalResponse(int response) {
    if (mentalResponse.contains(response)) {
      mentalResponse.remove(response);
    } else {
      mentalResponse.add(response);
    }
    notifyListeners();
  }
}
