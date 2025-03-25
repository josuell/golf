import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/user/service/profil/profil_end_point.dart';
import 'package:inside_golf_mobile/app/models/profil/favorite_model.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';

class ProfilService {
  DioClient api = DioClient();

  Future<Response> sendTimezone(String timezone) async {
    try {
      Response res = await api
          .dio()
          .then((onValue) => onValue.put(ProfilEndPoint.sendTimezone, data: {"timezone": timezone}))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return res;
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  Future<ProfilModel> getProfil() async {
    try {
      Response response = await api
          .dio()
          .then(
            (method) => method.get(ProfilEndPoint.profil),
          )
          .timeout(const Duration(
            seconds: ConstantValue.timeoutDuration,
          ));
      return ProfilModel.fromJson(response.data);
    } on DioException catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<String> editProfilImage(String imagePath) async {
    try {
      var formData = FormData.fromMap({"image": await MultipartFile.fromFile(imagePath)});
      Response response = await api
          .dio()
          .then((request) => request.post(ProfilEndPoint.editProfilImage, data: formData))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return response.data["imageUrl"];
    } on DioException catch (error) {
      throw Exception(error);
    }
  }

  Future<void> editProfil(Map<String, dynamic> data) async {
    try {
      Response response = await api
          .dio()
          .then((request) => request.post(ProfilEndPoint.editProfil, data: data))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return response.data;
    } on DioException catch (error) {
      throw Exception(error);
    }
  }

  Future<List<FavoriteModel>> getFavorite({required isTraining}) async {
    try {
      Response response = await api
          .dio()
          .then(
            (method) => method.get(ProfilEndPoint.getFavorite, queryParameters: {
              "training": isTraining,
            }),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return (response.data as List).map((e) => FavoriteModel.fromJson(e)).toList();
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> addToFavorite(Map<String, dynamic> data) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.post(ProfilEndPoint.addToFavorite, data: data),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> removeFavorite(List<Map<String, dynamic>> data) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.post(ProfilEndPoint.removeFavorite, data: {"data": data}),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> sendMailToRequestDeletion() async {
    try {
      await api
          .dio()
          .then(
            (method) => method.post(ProfilEndPoint.sendMailForDeletion),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      print("mety");
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> confirmAccountDeletion(String confirmationToken) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.post(ProfilEndPoint.confirmDeletion, data: {
              "access_token": confirmationToken,
            }),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } on DioException catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    } catch (error) {
      rethrow;
    }
  }
}
