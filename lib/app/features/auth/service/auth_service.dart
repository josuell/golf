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

  Future<dynamic> login(Map<String, String> user) async {
    Response response = await api
        .dio()
        .then((methode) => methode.post(AuthEndPoint.signin, data: user));
    // return TokenModel(token: response.data.token.toString(), refreshToken: response.data.refresh_token);
    return response.data;
  }

  Future<dynamic> googleSignService(Map<String, String> user) async {
    Response response = await api
        .dio()
        .then((methode) => methode.post(AuthEndPoint.googleSignin, data: user));
    return response.data;
  }
}
