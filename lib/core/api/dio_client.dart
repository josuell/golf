import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/constants/shared_preference_key.dart';
import 'package:inside_golf_mobile/app/screen/onBoarding/on_boarding_screen.dart';
import 'package:inside_golf_mobile/main.dart';
import 'package:inside_golf_mobile/utils/shared_preference_utils.dart';

class DioClient {
  Dio api = Dio();
  String? _token = "";
  String? _refreshToken = "";
  bool isRefreshing = false;
  String refreshTokenEndPoint = "/api/token/refresh";

  int tokenUtilsIndex = 0;
  int refreshTokenUtilsIndex = 1;

  int _retryAttempt = 1;

  final prefs = SharedPreferencesUtils.instance;

  Future<void> accessToken() async {
    if (isRefreshing) {
      await prefs.setStringValue(SharedPreferenceKey.accessToken, "");
    }
    _token = await prefs.getStringValue(SharedPreferenceKey.accessToken);
    _refreshToken = await prefs.getStringValue(SharedPreferenceKey.refreshToken);
  }

  Future<void> updateToken(newToken, newRefreshToken) async {
    await prefs.setStringValue(SharedPreferenceKey.accessToken, newToken);
    await prefs.setStringValue(SharedPreferenceKey.refreshToken, newRefreshToken);
    _token = (await prefs.isKeyExist(SharedPreferenceKey.accessToken) == false) ? "" : await prefs.getStringValue(SharedPreferenceKey.accessToken);
    _refreshToken = await prefs.getStringValue(SharedPreferenceKey.refreshToken);
  }

  Future<void> deleteToken() async {
    await prefs.deletePreferencesKey(SharedPreferenceKey.accessToken);
    await prefs.deletePreferencesKey(SharedPreferenceKey.refreshToken);
  }

  Future<Dio> dio({String? resetPasswordToken = "", String? contentType}) async {
    await accessToken();

    api.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) async {
      if (!options.path.contains('https')) {
        options.path = options.path;
      }

      options.baseUrl = ConstantValue.baseUrl;
      options.headers['Content-Type'] = contentType ?? "application/json";

      if (_token!.isNotEmpty || resetPasswordToken!.isNotEmpty) {
        options.headers['Authorization'] = resetPasswordToken!.isNotEmpty ? resetPasswordToken : "Bearer $_token";
      }

      return handler.next(options);
    }, onError: (DioException error, handler) async {
      if (error.response?.statusCode == 401 && (error.response?.data['message'] == "Expired JWT Token")) {
        if (_refreshToken!.isNotEmpty) {
          isRefreshing = true;
          await refreshToken();
          return handler.resolve(await _retry(error.requestOptions));
        }
      } else if (error.response?.statusCode == 401 && (error.response?.data['errorCode'] == 2)) {
      } else if (error.response?.statusCode == 401 && (error.response?.data['errorCode'] == 3)) {
      } else if (error.response?.statusCode == 500) {
        return handler.next(error);
      } else {
        if (error.response!.data["message"] != null) {
          if ((error.response!.data['message'].toString().contains("Connection reset by peer") && _retryAttempt < 3)) {
            _retryAttempt += 1;
            return handler.resolve(await _retry(error.requestOptions));
          }
        }
        return handler.next(error);
      }
    }));
    return api;
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    final options = Options(method: requestOptions.method, headers: requestOptions.headers);
    return dio().then(
      (method) => method.request<dynamic>(
        requestOptions.path,
        data: requestOptions.data,
        queryParameters: requestOptions.queryParameters,
        options: options,
      ),
    );
  }

  Future<void> refreshToken() async {
    try {
      final response = await dio().then(
        (method) => method.post(
          refreshTokenEndPoint,
          data: {'refresh_token': _refreshToken},
        ),
      );

      isRefreshing = false;
      String newToken = response.data['token'];
      String newRefreshToken = response.data['refresh_token'];
      await updateToken(newToken, newRefreshToken);
    } catch (e) {
      _token = null;
      await deleteToken();
      navigatorKey.currentState!.pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const OnBoardingScreen()),
        (route) => false,
      );
      throw Exception();
    }
  }
}
