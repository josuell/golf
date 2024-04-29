import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/user/service/user/user_end_point.dart';
import 'package:inside_golf_mobile/app/models/question/question_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class UserService {
  DioClient api = DioClient();
  Future<QuestionModel> getQuestion() async {
    try {
      Response response = await api
          .dio()
          .then((methode) => methode.get(UserEndPoint.getQuestion));

      return QuestionModel.fromJson(response.data);
    } on DioException catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> postQuestion(Map<String, dynamic> data) async {
    try {
      await api.dio().then(
          (methode) => methode.post(UserEndPoint.postQuestion, data: data));
    } on DioException catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }
}
