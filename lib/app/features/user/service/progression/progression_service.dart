import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/user/service/progression/progression_end_point.dart';
import 'package:inside_golf_mobile/app/models/progression/current_hcp_model.dart';
import 'package:inside_golf_mobile/app/models/progression/mounth_progression_model.dart';
import 'package:inside_golf_mobile/app/models/progression/objective_model.dart';
import 'package:inside_golf_mobile/app/models/progression/progression_note_model.dart';
import 'package:inside_golf_mobile/app/models/progression/progression_video_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';

class ProgressionService {
  DioClient api = DioClient();

  Future<List<ProgressionNoteModel>> getNote(GameSector sector) async {
    try {
      Response response = await api
          .dio()
          .then(
            (method) => method.get(ProgressionEndPoint.getNotes, queryParameters: {
              "gameSector": sector.gameSectorIndex,
            }),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return (response.data["progressionNoteItem"] as List).map((e) => ProgressionNoteModel.fromJson(e)).toList();
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> sendNote(FormData data) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.post(ProgressionEndPoint.sendNotes, data: data),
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
            (method) => method.put(
              ProgressionEndPoint.deleteAudioNotes,
              queryParameters: {
                "uuid": uuid,
              },
            ),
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
              ProgressionEndPoint.deleteVideoNotes,
              queryParameters: {
                "uuid": uuid,
                "noteUuid": noteUuid,
              },
            ),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<ObjectiveModel> getObjectives() async {
    try {
      Response response = await api
          .dio()
          .then(
            (method) => method.get(ProgressionEndPoint.getObjectives),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return ObjectiveModel.fromJson(response.data["objectifId"]);
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<CurrentHCPModel> getCurrentHCP() async {
    try {
      Response response = await api
          .dio()
          .then(
            (method) => method.get(ProgressionEndPoint.getCurrentHCP),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return CurrentHCPModel.fromJson(response.data["data"]);
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<MonthProgressionModel> getCurveProgressionStats() async {
    try {
      Response response = await api
          .dio()
          .then(
            (method) => method.get(ProgressionEndPoint.getCurveProgressionStats),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return MonthProgressionModel.fromJson(response.data["data"]);
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> changeObjective(int id) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.post(ProgressionEndPoint.sendObjective, data: {
              "objectifId": id,
            }),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<List<ProgressionVideoModel>> getVideoSwing() async {
    try {
      Response response = await api
          .dio()
          .then(
            (method) => method.get(ProgressionEndPoint.getVideoSwing),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return response.data["videos"] != null ? (response.data["videos"] as List).map((json) => ProgressionVideoModel.fromJson(json)).toList() : [];
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> uploadVideo(FormData data) async {
    try {
      await api.dio().then((method) => method.post(ProgressionEndPoint.uploadVideo, data: data)).timeout(const Duration(minutes: 5));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }

  Future<void> removeVideo(String uuid) async {
    try {
      await api
          .dio()
          .then(
            (method) => method.post(ProgressionEndPoint.removeVideo, data: {
              "uuid": uuid,
            }),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
    } catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }
}
