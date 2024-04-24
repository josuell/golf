import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:inside_golf_mobile/app/features/auth/service/auth_service.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/utils/format_string.dart';
import 'package:inside_golf_mobile/utils/shared_preference_utils.dart';

class AuthProvider with ChangeNotifier {
  AuthService authService = AuthService();
  String errorMessage = "";
  final GoogleSignIn googleAuth = GoogleSignIn();

  Future<void> register(BuildContext context, Map<String, String> user) async {
    try {
      await authService.signUpService(user);

      // ignore: use_build_context_synchronously
      await login(context, {
        "email": user['email'].toString(),
        "password": user['password'].toString(),
      });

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

  Future<void> deleteToken() async {
    final prefs = SharedPreferencesUtils.instance;
    await prefs.setStringValue('access_token', "");
    await prefs.setStringValue('refresh_token', "");
  }

  Future<void> checkToken() async {
    final prefs = SharedPreferencesUtils.instance;
    String token = await prefs.getStringValue('access_token');
    if (token.isNotEmpty) {
      //   connected
    } else {
      // !connected
    }
    notifyListeners();
  }

  Future<void> googleLogin() async {
    GoogleSignInAccount? googleUser;
    Map<String, String> userParams;

    try {
      googleUser = await googleAuth.signIn();
      if (googleUser != null) {
        Map<String, String> displayName =
            formatFullName(googleUser!.displayName);
        userParams = {
          'email': googleUser.email ?? '',
          'firstname': displayName['firstName'] ?? '',
          'lastname': displayName['lastName'] ?? '',
          'googleId': googleUser.id ?? '',
          'imageUrl': googleUser.photoUrl ?? ''
        };
        try {
          dynamic response = await authService.googleSignService(userParams);
          await saveToken(response['token'], response['refresh_token']);
        } catch (e) {
          errorMessage = e.toString();
        }
      }
    } catch (error) {
      errorMessage = 'Unexpected error';
    }
  }

  Future<void> googleLogOut() async {
    googleAuth.signOut();
  }
}
