import 'package:flutter/material.dart';

class AuthAppProvider with ChangeNotifier {}


// import 'package:dio/dio.dart';
// import 'package:fpdart/fpdart.dart';
// import 'package:inside_golf_mobile/app/features/auth/auth.dart';
// import 'package:inside_golf_mobile/core/api/dio_client.dart';
// import 'package:inside_golf_mobile/core/error/failures.dart';

// abstract interface class AuthRemoteDataSource {
//   Future<dynamic> registerWithEmailandPassword({
//     required String firstname,
//     required String lastname,
//     required String password,
//     required String email,
//     required String birthdate,
//     required String phone,
//   });

//   Future<String> signinWithEmailandPassword(
//       {required String email, required String password});
// }

// class AuthRemoteDataSourceImplementation implements AuthRemoteDataSource {
//   final DioClient _client;

//   AuthRemoteDataSourceImplementation(this._client);

//   @override
//   Future<dynamic> registerWithEmailandPassword(
//       {required String firstname,
//       required String lastname,
//       required String password,
//       required String email,
//       required String birthdate,
//       required String phone}) async {
//     try {
//       final response = await _client
//           .dio()
//           .then((method) => method.post("/user/register", data: {
//                 firstname: firstname,
//                 lastname: lastname,
//                 password: password,
//                 email: email,
//                 birthdate: birthdate,
//                 phone: phone
//               }));
//       return response;
//     } catch (e) {
//       throw Exception();
//     }
//   }

//   @override
//   Future<String> signinWithEmailandPassword({
//     required String email,
//     required String password,
//   }) async {
//     try {} catch (e) {}
//     throw UnimplementedError();
//   }
// }
