import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/training/service/training_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/program_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class TrainingService {
  final DioClient _api = DioClient();

  Future<List<ProgramModel>> getAllPrograms() async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(TrainingEndpoint.programs));
      return (response.data["hydra:member"] as List<dynamic>)
          .map((e) => ProgramModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw Exception(error);
    }
  }
}
