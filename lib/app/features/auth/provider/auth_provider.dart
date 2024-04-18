import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/auth/service/auth_service.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/utils/shared_preference_utils.dart';

class AuthProvider with ChangeNotifier {
  AuthService authService = AuthService();
  String errorMessage = "";

  Future<void> register(BuildContext context, Map<String, String> user) async {
    try {
      await authService.signUpService(user);
      notifyListeners();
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
    } catch (error) {
      if (error != null) {
        errorMessage = "Verify email & password";
      } else {
        errorMessage = 'Unexpected error';
      }
    }
  }

  Future<void> saveToken(newToken, newRefreshToken) async {
    final prefs = SharedPreferencesUtils.instance;
    await prefs.setStringValue('access_token', newToken);
    await prefs.setStringValue('refresh_token', newRefreshToken);
  }
}
