import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/auth/service/auth_service.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/utils/shared_preference_utils.dart';

class AuthProvider with ChangeNotifier {
  AuthService authService = AuthService();
  String errorMessage = "";

  Future<void> register(BuildContext context, Map<String, String> user) async {
    try {
      await authService.signUpService(user);
      notifyListeners();
      print("signin done");
    } catch (error) {
      if (error.toString() == "422") {
        // errorMessage = AppLocalizations.of(context)!.emailExist;
        errorMessage = "Email already exist";
      } else {
        errorMessage = "Unexpected error";
      }
    }
  }

  Future<void> login(BuildContext context, Map<String, String> user) async {
    try {
      var response = await authService.login(user);
      print("response login: $response");
      await saveToken(response.token, response.refresh_token);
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
