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
    } catch (error) {
      throw Exception(error);
    }
  }

  Future<TokenModel> login(Map<String, String> user) async {
    Response response = await api
        .dio()
        .then((methode) => methode.post(AuthEndPoint.signin, data: user));
    return TokenModel.fromJson(response.data);
  }

  Future<TokenModel> googleSignInService(Map<String, String> user) async {
    try {
      Response response = await api.dio().then(
          (methode) => methode.post(AuthEndPoint.googleSignin, data: user));
      return TokenModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<TokenModel> appleSignInService(Map<String, String> user) async {
    try {
      Response response = await api.dio().then(
          (methode) => methode.post(AuthEndPoint.googleSignin, data: user));
      return TokenModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<dynamic> sendMailToResetPassword(Map<String, String> data) async {
    try {
      Response response = await api.dio().then(
            (methode) => methode.post(
              AuthEndPoint.sendMailToReset,
              data: data,
            ),
          );
      return response.statusCode;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<dynamic> resetPassword(Map<String, String> data) async {
    try {
      Response response = await api.dio().then(
            (methode) => methode.put(
              AuthEndPoint.resetPassword,
              data: data,
            ),
          );
      return response.statusCode;
    } catch (e) {
      throw Exception(e);
    }
  }
}
