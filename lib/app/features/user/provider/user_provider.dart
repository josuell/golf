import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/service/user/user_service.dart';
import 'package:inside_golf_mobile/app/models/question/question_model.dart';

class UserProvider with ChangeNotifier {
  QuestionModel? questionModel;
  UserService userService = UserService();
  bool isLoading = false;

  UserProvider() {
    getQuestion();
  }

  void onLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  Future<void> getQuestion() async {
    try {
      onLoading(true);
      QuestionModel question = await userService.getQuestion();
      questionModel = question;
    } catch (e) {
      throw Exception();
    } finally {
      onLoading(false);
    }
  }
}
