import 'package:fpdart/fpdart.dart';
import 'package:inside_golf_mobile/core/error/failures.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, String>> signUpWithEmailandPassword({
    required String firstname,
    required String lastname,
    required String password,
    required String email,
    required String birthdate,
    String phone,
  });

  Future<Either<Failure, String>> signinWithEmailandPassword(
      {required String email, required String password});
}
