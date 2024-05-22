import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/service/question/question_service.dart';
import 'package:inside_golf_mobile/app/models/question/question_model.dart';

class QuestionProvider with ChangeNotifier {
  QuestionModel? questionModel;
  QuestionService userService = QuestionService();
  bool isLoading = false;
  String errorMessage = "";
  bool onFetchQuestionError = false;

  int objectifResponse = -1;
  double hcpResponse = 1;
  List<String> trainingDayResponse = [];
  Map<String, int> trainingTimeResponse = {};
  Map<String, int> trainingTimeHomeResponse = {"8": 1};
  Map<String, int> gameSectorResponse = {
    "1": 1,
    "2": 1,
    "3": 1,
    "4": 1,
    "5": 1,
    "6": 1
  };
  List<int> technicResponse = [];
  List<int> tacticResponse = [];
  Map<String, int> physicResponse = {"1": 1, "2": 1, "3": 1, "4": 1, "5": 1};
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
    gameSectorResponse = {"1": 1, "2": 1, "3": 1, "4": 1, "5": 1, "6": 1};
    technicResponse = [];
    tacticResponse = [];
    physicResponse = {"1": 1, "2": 1, "3": 1, "4": 1, "5": 1};
    mentalResponse = [];
    questionModel = null;
    notifyListeners();
  }

  Future<void> getQuestion() async {
    try {
      onLoading(true);
      QuestionModel question = await userService.getQuestion();
      questionModel = question;
      onLoading(false);
    } catch (e) {
      onFetchQuestionError = true;
      onLoading(false);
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
        gameSector: gameSectorResponse,
        technic: technicResponse,
        physic: physicResponse,
        tactic: tacticResponse,
        mental: mentalResponse,
      );
      welcomeVideoUrl = await userService.postQuestion(data);
      resetQuestion();
    } catch (e) {
      throw Exception();
    } finally {
      onLoading(false);
    }
  }

  void setObjectifResponse(int response) {
    objectifResponse = response;
    notifyListeners();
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
    trainingTimeHomeResponse["8"] = dropIndex + 1;
    notifyListeners();
  }

  void setGameSectorResponse(int index, response) {
    gameSectorResponse[gameSectorResponse.keys.elementAt(index)] = response;
    notifyListeners();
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
