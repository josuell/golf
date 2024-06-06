import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/training/service/foul/foul_endpoint.dart';
import 'package:inside_golf_mobile/app/models/training/foul/foul_general_parameter_model.dart';
import 'package:inside_golf_mobile/app/models/training/foul/section_foul_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class FoulService {
  final DioClient _api = DioClient();

  Future<FoulGeneralParameterModel> getTrainingFaults() async {
    Response response = await _api.dio().then(
          (value) => value.get(FoulEndpoint.list),
        );
    FoulGeneralParameterModel? generalParameterModel;
    List<SectionFoulModel> sections = [];
    for (var element in (response.data["hydra:member"] as List<dynamic>)) {
      if (element["@type"] == "SectionFault") {
        sections.add(
          SectionFoulModel.fromJson(element),
        );
      } else if (element["@type"] == "GeneralParameters") {
        generalParameterModel = FoulGeneralParameterModel.fromJson(element);
      }
    }

    if (generalParameterModel != null) {
      generalParameterModel.sections = sections;
    }
    return generalParameterModel!;
  }
}
