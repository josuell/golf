import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:inside_golf_mobile/app/constants/shared_preference_key.dart';
import 'package:inside_golf_mobile/app/constants/status_code_constants.dart';
import 'package:inside_golf_mobile/app/features/auth/service/auth_service.dart';
import 'package:inside_golf_mobile/app/models/user/token.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/utils/shared_preference_utils.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthProvider with ChangeNotifier {
  AuthService authService = AuthService();
  String errorMessage = "";
  SigninMethod signinMethod = SigninMethod.usernamePassword;
  final GoogleSignIn googleAuth = GoogleSignIn();
  bool isLoading = false;
  bool isConnected = false;

  void onLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  Future<void> register(BuildContext context, Map<String, String> user) async {
    try {
      onLoading(true);
      await authService.signUpService(user);

      // ignore: use_build_context_synchronously
      await login(context, {
        "email": user['email'].toString(),
        "password": user['password'].toString(),
      });

      onLoading(false);
    } on DioException catch (e) {
      if (e.response!.statusCode == ConstantValue.emailExistStatusCode) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.emailExist;
      } else {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.userNotCreatedError;
      }
      throw Exception(e);
    } finally {
      onLoading(false);
    }
  }

  Future<String?> _pushNotificationToken() async {
    String? pushToken = "";
    // if (Platform.isAndroid) {
    pushToken = await FirebaseMessaging.instance.getToken();
    // } else {
    //   pushToken = await FirebaseMessaging.instance.getAPNSToken();
    // }
    return pushToken!;
  }

  Future<void> login(BuildContext context, Map<String, dynamic> user) async {
    try {
      onLoading(true);
      String? fcmToken = await _pushNotificationToken();
      user.addAll({
        "firebaseToken": [fcmToken!],
        "isAndroid": Platform.isAndroid,
      });
      TokenModel response = await authService.login(user);
      await saveToken(
        accessToken: response.token,
        refreshToken: response.refreshToken,
        firebaseToken: fcmToken,
      );
      isConnected = true;
      onLoading(false);
    } on DioException catch (error) {
      if (error.response?.statusCode == 401) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.badCredentialMessage;
      } else {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.unexpectedError;
      }
      onLoading(false);
      throw Exception();
    } catch (e) {
      // ignore: use_build_context_synchronously
      errorMessage = AppLocalizations.of(context)!.unexpectedError;
    } finally {
      onLoading(false);
    }
  }

  Future<void> saveToken({
    required String accessToken,
    required String refreshToken,
    required String firebaseToken,
  }) async {
    final prefs = SharedPreferencesUtils.instance;
    await prefs.setStringValue(SharedPreferenceKey.accessToken, accessToken);
    await prefs.setStringValue(SharedPreferenceKey.refreshToken, refreshToken);
    await prefs.setStringValue(SharedPreferenceKey.firebaseToken, firebaseToken);
  }

  Future<void> deleteAuthToken() async {
    final prefs = SharedPreferencesUtils.instance;
    await prefs.deletePreferencesKey(SharedPreferenceKey.accessToken);
    await prefs.deletePreferencesKey(SharedPreferenceKey.refreshToken);
    await prefs.deletePreferencesKey(SharedPreferenceKey.firebaseToken);
    notifyListeners();
  }

  Future<void> logOut() async {
    try {
      final prefs = SharedPreferencesUtils.instance;
      String token = await prefs.getStringValue(SharedPreferenceKey.firebaseToken);
      if (token.isNotEmpty) {
        await authService.deleteFirebaseToken(token);
      }

      await deleteAuthToken();

      switch (signinMethod) {
        case SigninMethod.google:
          await googleLogOut();
          break;
        default:
          break;
      }
      isConnected = false;
      notifyListeners();
    } catch (e) {
      throw Exception();
    }
  }

  Future<bool> hasToken() async {
    final prefs = SharedPreferencesUtils.instance;
    // String token = await prefs.getStringValue(SharedPreferenceKey.accessToken);
    // bool hasTokenValue = token.isNotEmpty;
    bool hasTokenValue =await prefs.isKeyExist(SharedPreferenceKey.accessToken);
    notifyListeners();
    return hasTokenValue;
  }

  Future<void> signingWithFacebook(BuildContext context) async {
    try {
      onLoading(true);
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: [
          'public_profile',
          'email',
        ],
      );
      onLoading(false);
      // } on DioException catch (e) {
      //   if (e.response!.statusCode == ConstantValue.emailExistStatusCode) {
      //     // ignore: use_build_context_synchronously
      //     errorMessage = AppLocalizations.of(context)!.emailExistGoogle;
      //   } else if (e.response!.statusCode == 403) {
      //     // ignore: use_build_context_synchronously
      //     errorMessage = AppLocalizations.of(context)!.userNotCreatedError;
      //   } else {
      //     // ignore: use_build_context_synchronously
      //     errorMessage = AppLocalizations.of(context)!.unexpectedError;
      //   }
      //   throw Exception(e);
    } catch (e) {
      // ignore: use_build_context_synchronously
      errorMessage = AppLocalizations.of(context)!.unexpectedError;
      String error = e.toString().contains("sign_in_failed") ? e.toString() : "Dissmiss";
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> signingWithGoogle(BuildContext context) async {
    GoogleSignInAccount? googleUser;
    Map<String, dynamic> userParams;

    try {
      onLoading(true);
      googleUser = await googleAuth.signIn();
      if (googleUser != null) {
        Map<String, String> displayName = FormatStringUtils.formatFullName(googleUser.displayName);
        userParams = {
          'email': googleUser.email,
          'firstname': displayName['firstName'] ?? "",
          'lastname': displayName['lastName'] ?? '',
          'googleId': googleUser.id,
        };
        String? fcmToken = await _pushNotificationToken();
        userParams.addAll({
          "firebaseToken": [fcmToken!],
          "isAndroid": Platform.isAndroid,
        });
        TokenModel response = await authService.googleSignInService(userParams);
        await saveToken(
          accessToken: response.token,
          refreshToken: response.refreshToken,
          firebaseToken: fcmToken,
        );
        signinMethod = SigninMethod.google;
      } else {
        throw Exception("Dissmiss");
      }
    } on DioException catch (e) {
      if (e.response!.statusCode == ConstantValue.emailExistStatusCode) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.emailExistGoogle;
      } else if (e.response!.statusCode == 403) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.userNotCreatedError;
      } else {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.unexpectedError;
      }
      throw Exception(e);
    } catch (e) {
      // ignore: use_build_context_synchronously
      errorMessage = AppLocalizations.of(context)!.unexpectedError;
      String error = e.toString().contains("sign_in_failed") ? e.toString() : "Dissmiss";
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> sigingWithApple(BuildContext context) async {
    try {
      onLoading(true);
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      Map<String, dynamic> userParams = {
        "accessToken": credential.authorizationCode,
        "userIdentifier": credential.userIdentifier!,
      };
      if ((credential.givenName != null) || (credential.familyName != null) || (credential.email != null)) {
        userParams.addAll({
          "firstname": credential.givenName!,
          "lastname": credential.familyName!,
        });
      }

      String? fcmToken = await _pushNotificationToken();
      userParams.addAll({
        "firebaseToken": [fcmToken!],
        "isAndroid": Platform.isAndroid ? true : false,
      });
      TokenModel response = await authService.appleSignInService(userParams);
      await saveToken(
        accessToken: response.token,
        refreshToken: response.refreshToken,
        firebaseToken: fcmToken,
      );
      signinMethod = SigninMethod.apple;
    } on DioException catch (e) {
      if (e.response!.statusCode == ConstantValue.emailExistStatusCode) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.emailExistApple;
      } else if (e.response!.statusCode == 403) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.userNotCreatedError;
      } else {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.unexpectedError;
      }
      throw Exception(e);
    } catch (e) {
      // ignore: use_build_context_synchronously
      errorMessage = AppLocalizations.of(context)!.unexpectedError;
      throw Exception(e);
    } finally {
      onLoading(false);
    }
  }

  Future<void> googleLogOut() async {
    await googleAuth.signOut();
  }

  Future<void> sendMailToResetPassword(BuildContext context, Map<String, String> data) async {
    try {
      onLoading(true);
      await authService.sendMailToResetPassword(data);
    } on DioException catch (error) {
      if (error.response!.statusCode == 404) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.emailNotExist;
      } else {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.unexpectedError;
      }
      throw Exception(error);
    } catch (e) {
      // ignore: use_build_context_synchronously
      errorMessage = AppLocalizations.of(context)!.unexpectedError;
    } finally {
      onLoading(false);
    }
  }

  Future<void> changePassword(BuildContext context, {required Map<String, String> data}) async {
    try {
      onLoading(true);
      await authService.changePassword(data);
      onLoading(false);
    } on DioException catch (error) {
      if (error.response!.data["message"].toString().toLowerCase().contains(
            StatusCodeConstants.wrongCurrentPassword.toLowerCase(),
          )) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.wrongCurrentPassword;
      } else {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.unexpectedError;
      }
      throw Exception(error);
    } catch (e) {
      // ignore: use_build_context_synchronously
      errorMessage = AppLocalizations.of(context)!.unexpectedError;
      throw Exception();
    } finally {
      onLoading(false);
    }
  }

  Future<void> resetPassword(BuildContext context, {required Map<String, String> data, required String token}) async {
    try {
      onLoading(true);
      await authService.resetPassword(data, token);
      onLoading(false);
    } on DioException catch (error) {
      if (error.response!.statusCode == 401) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.linkExpired;
      } else {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.unexpectedError;
      }
      onLoading(false);
      throw Exception(error);
    } catch (e) {
      // ignore: use_build_context_synchronously
      errorMessage = AppLocalizations.of(context)!.unexpectedError;
    } finally {
      onLoading(false);
    }
  }
}

enum SigninMethod { usernamePassword, google, apple, facebook }
