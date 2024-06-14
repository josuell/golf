import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/training/service/custom_section/custom_section_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/customSection/custom_section_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class CustomSectionService {
  final DioClient _api = DioClient();

  Future<CustomSectionModel> getCustomSections() async {
    Response response =
        await _api.dio().then((value) => value.get(CustomSectionEndpoint.list));
    return CustomSectionModel.fromJson(response.data);
  }
}
