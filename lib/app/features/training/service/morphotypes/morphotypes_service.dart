import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/service/morphotypes/morphotypes_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/category_model.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_details_model.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_model.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/trajectory_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class MorphotypesService {
  final DioClient _api = DioClient();

  Future<List<MorphotypeCategoryModel>> getCategories() async {
    try {
      Response response = await _api
          .dio()
          .then(
            (value) => value.get(MorphotypesEndpoint.categories),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return (response.data["hydra:member"] as List<dynamic>)
          .map((e) => MorphotypeCategoryModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<MorphotypeModel>> getMorphotypes(
      {required int categoryId}) async {
    try {
      Response response = await _api
          .dio()
          .then(
            (value) => value
                .get(MorphotypesEndpoint.morphotypes(categoryId: categoryId)),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return response.data["morphotypes"] != null
          ? (response.data["morphotypes"] as List<dynamic>)
              .map((e) => MorphotypeModel.fromJson(e))
              .toList()
          : [];
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<TrajectoryModel>> getTrajectories(
      {required int morphotypeId}) async {
    try {
      Response response = await _api
          .dio()
          .then(
            (value) => value.get(
                MorphotypesEndpoint.trajectories(morphotypeId: morphotypeId)),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return (response.data["hydra:member"] as List<dynamic>)
          .map((e) => TrajectoryModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<MorphotypeDetails> getDetails({required int trajectoryId}) async {
    try {
      Response response = await _api
          .dio()
          .then(
            (value) => value
                .get(MorphotypesEndpoint.details(trajectoryId: trajectoryId)),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return MorphotypeDetails.fromJson(response.data);
    } catch (e) {
      throw Exception();
    }
  }
}
