import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/models/user/token.dart';
import 'package:inside_golf_mobile/app/features/auth/service/auth_end_point.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class AuthService {
  final api = DioClient();

  Future<dynamic> signUpService(Map<String, String> user) async {
    try {
      Response response = await api
          .dio()
          .then((methode) => methode.post(AuthEndPoint.signup, data: user));

      return response.statusCode;
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<TokenModel> login(Map<String, String> user) async {
    Response response = await api
        .dio()
        .then((methode) => methode.post(AuthEndPoint.signin, data: user));
    return TokenModel.fromJson(response.data);
  }

  Future<dynamic> googleSignInService(Map<String, String> user) async {
    try {
      Response response = await api.dio().then(
          (methode) => methode.post(AuthEndPoint.googleSignin, data: user));
      return TokenModel.fromJson(response.data);
    } catch (e) {
      throw Exception();
    }
  }

  Future<dynamic> appleSignInService(Map<String, String> user) async {
    try {
      Response response = await api.dio().then(
          (methode) => methode.post(AuthEndPoint.googleSignin, data: user));
      return TokenModel.fromJson(response.data);
    } catch (e) {
      throw Exception();
    }
  }
}
