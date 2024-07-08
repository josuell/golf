import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/user/service/question/question_end_point.dart';
import 'package:inside_golf_mobile/app/models/question/question_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';

class QuestionService {
  DioClient api = DioClient();
  Future<QuestionModel> getQuestion() async {
    try {
      Response response = await api
          .dio()
          .then((methode) => methode.get(QuestionEndPoint.getQuestion))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));

      return QuestionModel.fromJson(response.data);
    } on DioException catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> postQuestion(Map<String, dynamic> data) async {
    try {
      Response response = await api
          .dio()
          .then((methode) =>
              methode.post(QuestionEndPoint.postQuestion, data: data))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return response.data!["returnVideoUrl"] != null
          ? FormatStringUtils.parseVimeoUrlToID(
              response.data!["returnVideoUrl"],
            )
          : "";
    } on DioException catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }
}
