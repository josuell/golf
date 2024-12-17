import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/models/user/token.dart';
import 'package:inside_golf_mobile/app/features/auth/service/auth_end_point.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class AuthService {
  final api = DioClient();

  Future<dynamic> signUpService(Map<String, String> user) async {
    Response response = await api
        .dio()
        .then((methode) => methode.post(AuthEndPoint.signup, data: user))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));

    return response.statusCode;
  }

  Future<TokenModel> login(Map<String, dynamic> user) async {
    Response response = await api
        .dio()
        .then((methode) => methode.post(AuthEndPoint.signin, data: user))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return TokenModel.fromJson(response.data);
  }

  Future<TokenModel> googleSignInService(Map<String, dynamic> user) async {
    Response response = await api
        .dio()
        .then((methode) => methode.post(AuthEndPoint.googleSignin, data: user))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return TokenModel.fromJson(response.data);
  }

  Future<TokenModel> appleSignInService(Map<String, dynamic> user) async {
    try {
      Response response = await api
          .dio()
          .then((methode) => methode.post(AuthEndPoint.appleSignin, data: user))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return TokenModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<dynamic> sendMailToResetPassword(Map<String, String> data) async {
    Response response = await api
        .dio()
        .then((methode) => methode.post(AuthEndPoint.sendMailToReset, data: data))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return response.statusCode;
  }

  Future<dynamic> resetPassword(Map<String, String> data, String token) async {
    Response response = await api
        .dio(resetPasswordToken: token)
        .then((methode) => methode.put(AuthEndPoint.resetPassword, data: data))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return response.statusCode;
  }

  Future<dynamic> changePassword(Map<String, String> data) async {
    Response response = await api
        .dio()
        .then((methode) => methode.post(AuthEndPoint.changePassword, data: data))
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    return response.statusCode;
  }

  Future<void> deleteFirebaseToken(String token) async {
    try {
      print(token);
      await api.dio().then((methode) => methode.put(AuthEndPoint.deleteFirebaseToken, data: {
            "firebaseToken": [token],
          }));
    } catch (e) {
      throw Exception();
    }
  }
}
