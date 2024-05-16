import 'dart:io';

import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/user/service/profil/profil_end_point.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/user/service/profil/profil_end_point.dart';

class ProfilService {
  DioClient api = DioClient();
  Future<ProfilModel> getProfil() async {
    try {
      Response response = await api
          .dio()
          .then((method) => method.get(ProfilEndPoint.profil))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return ProfilModel.fromJson(response.data);
    } on DioException catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<String> editProfilImage(String imagePath) async {
    try {
      var formData =
          FormData.fromMap({"image": await MultipartFile.fromFile(imagePath)});
      Response response = await api
          .dio()
          .then((request) =>
              request.post(ProfilEndPoint.editProfilImage, data: formData))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return response.data["imageUrl"];
    } on DioException catch (error) {
      throw Exception(error);
    }
  }
}
