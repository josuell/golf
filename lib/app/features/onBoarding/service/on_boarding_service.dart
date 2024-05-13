import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/user/service/profil/profil_end_point.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class ProfilService {
  final api = DioClient();
  Future<ProfilModel> getProfil() async {
    try {
      Dio dio = await api.dio();
      Response response = await dio.get(ProfilEndPoint.profil);
      return ProfilModel.fromJson(response.data);
    } on DioException catch (error, stacktrace) {
      throw Exception("Exception occured: $error stackTrace: $stacktrace");
    }
  }
}
