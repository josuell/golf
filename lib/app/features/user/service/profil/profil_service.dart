import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/user/service/profil/profil_end_point.dart';
import 'package:inside_golf_mobile/app/models/profil/favorite_model.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/app/models/progression/progression_note_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';

class ProfilService {
  DioClient api = DioClient();

  Future<Response> sendTimezone(String timezone) async {
    try {
      Response res = await api
          .dio()
          .then((onValue) => onValue
              .put(ProfilEndPoint.sendTimezone, data: {"timezone": timezone}))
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

  Future<List<ProgressionNoteModel>> getNote(GameSector sector) async {
    try {
      Response response = await api
          .dio()
          .then(
            (method) => method.get(ProfilEndPoint.getNotes, queryParameters: {
              "gameSector": sector.gameSectorIndex,
            }),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return (response.data["progressionNoteItem"] as List)
          .map((e) => ProgressionNoteModel.fromJson(e))
          .toList();
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> sendNote(FormData data) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.post(ProfilEndPoint.sendNotes, data: data),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> deleteAudioNote(String uuid) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.put(ProfilEndPoint.deleteAudioNotes(uuid)),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> deleteVideoNote(String uuid, String noteUuid) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.put(
              ProfilEndPoint.deleteVideoNotes(uuid, noteUuid),
            ),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<List<FavoriteModel>> getFavorite({required isTraining}) async {
    try {
      Response response = await api
          .dio()
          .then(
            (method) =>
                method.get(ProfilEndPoint.getFavorite, queryParameters: {
              "training": isTraining,
            }),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return (response.data as List)
          .map((e) => FavoriteModel.fromJson(e))
          .toList();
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

  Future<void> removeFavorite(Map<String, dynamic> data) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.post(ProfilEndPoint.removeFavorite, data: data),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }
}
