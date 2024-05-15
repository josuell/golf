import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/onBoarding/service/on_boarding_end_point.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';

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
}
