import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:inside_golf_mobile/app/features/auth/auth.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/core/api/list_api.dart';
import 'package:inside_golf_mobile/core/error/failures.dart';

abstract interface class AuthRemoteDataSource {
  Future<Either<Failure, RegisterResponse>> registerWithEmailandPassword({
    required String firstname,
    required String lastname,
    required String password,
    required String email,
    required String birthdate,
    required String phone,
  });

  Future<String> signinWithEmailandPassword(
      {required String email, required String password});
}

class AuthRemoteDataSourceImplementation implements AuthRemoteDataSource {
  final DioClient _client;

  AuthRemoteDataSourceImplementation(this._client);

  @override
  Future<Either<Failure, RegisterResponse>> registerWithEmailandPassword(
      {required String firstname,
      required String lastname,
      required String password,
      required String email,
      required String birthdate,
      required String phone}) async {
    final response = await _client.postRequest(ListAPI.signUp,
        converter: (response) =>
            RegisterResponse.fromJson(response as Map<String, dynamic>));
    return response;
  }

  @override
  Future<String> signinWithEmailandPassword({
    required String email,
    required String password,
  }) async {
    try {} catch (e) {}
    throw UnimplementedError();
  }
}
