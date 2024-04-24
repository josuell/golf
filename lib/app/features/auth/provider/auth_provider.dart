import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/auth/service/auth_service.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/utils/shared_preference_utils.dart';

class AuthProvider with ChangeNotifier {
  AuthService authService = AuthService();
  String errorMessage = "";

  Future<void> register(BuildContext context, Map<String, String> user) async {
    try {
      await authService.signUpService(user);

      // ignore: use_build_context_synchronously
      await login(context, {
        "email": user['email'].toString(),
        "password": user['password'].toString(),
      });

      notifyListeners();
    } on DioException catch (error) {
      if (error.response?.statusCode == ConstantValue.emailExistStatusCode) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.emailExist;
      } else {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.unexpectedError;
      }
      throw Exception();
    } catch (e) {
      // ignore: use_build_context_synchronously
      errorMessage = AppLocalizations.of(context)!.unexpectedError;
      throw Exception();
    }
  }

  Future<void> login(BuildContext context, Map<String, String> user) async {
    try {
      dynamic response = await authService.login(user);
      await saveToken(response['token'], response['refresh_token']);
      print("response login: $response");
    } on DioException catch (error) {
      if (error.response?.data["code"] == 401) {
        errorMessage = "Email or password incorrect.";
        // ignore: use_build_context_synchronously
        showDialog(
          context: context,
          builder: (_) => MessageDialog(
            text: errorMessage,
            dialogType: DialogType.error,
          ),
        );
      }
    }
  }

  Future<void> saveToken(newToken, newRefreshToken) async {
    final prefs = SharedPreferencesUtils.instance;
    await prefs.setStringValue('access_token', newToken);
    await prefs.setStringValue('refresh_token', newRefreshToken);
  }
}
