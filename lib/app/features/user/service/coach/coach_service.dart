import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/user/service/coach/coach_endpoint.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class CoachService {
  final DioClient _api = DioClient();

  Future<List<CoachModel>> getAllCoaches() async {
    try {
      Response response = await _api.dio().then(
            (value) => value.get(CoachEndPoint.listCoach),
          );
      return (response.data["hydra:member"] as List<dynamic>)
          .map(
            (e) => CoachModel.fromJson(e),
          )
          .toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<VideoModel>> getCoachVideos(String uuid) async {
    try {
      Response response = await _api.dio().then(
            (value) => value.get(CoachEndPoint.videoCoach(uuid)),
          );
      return (response.data["hydra:member"] as List<dynamic>)
          .map(
            (e) => VideoModel.fromJson(e),
          )
          .toList();
    } catch (e) {
      throw Exception();
    }
  }
}
