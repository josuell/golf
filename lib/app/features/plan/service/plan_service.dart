import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_endpoint.dart';
import 'package:inside_golf_mobile/app/models/plan/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_day_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_dayweek_model.dart';
import 'package:inside_golf_mobile/app/models/plan/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/utils/group_list_extension.dart';

class PlanService {
  final DioClient _api = DioClient();

  Future<List<TrainingTimePlanModel>> getTimePlanDuration() async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(PlanEndpoint.planDuration))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      if (response.statusCode == 200) {
        Map<String, dynamic> data = Map<String, dynamic>.from(response.data);
        List<TrainingTimePlanModel> durations = data.entries
            .map((entry) => TrainingTimePlanModel.fromJson(
                {"id": entry.key, "duration": entry.value}))
            .toList();
        return durations;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<SectorPlanModel>> getSectornThemePlan() async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(PlanEndpoint.sectornThemePlan))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      if (response.statusCode == 200) {
        var jsonData = response.data as List;
        return jsonData.map((json) => SectorPlanModel.fromJson(json)).toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<MenuImportListModel>> getMenuImportList() async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(PlanEndpoint.listImportVideo))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      if (response.statusCode == 200) {
        var jsonData = (response.data["hydra:member"] as List<dynamic>)
            .map((value) => MenuImportListModel.fromJson(value))
            .toList();
        return jsonData;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<PlanDayWeekModel>> getWeekPlans({
    required String startDate,
    required String endDate,
  }) async {
    Response response = await _api.dio().then(
          (value) => value.get(
            PlanEndpoint.weekPlans,
            queryParameters: {
              "weekStart": startDate,
              "weekEnd": endDate,
            },
          ),
        );
    final groupedData = (response.data as List)
        .map((json) => PlanDayModel.fromJson(json))
        .toList()
        .groupBy((plan) => plan.trainingDate);

    final result = groupedData.keys.map((key) {
      final date = DateTime.parse(key!);
      final plans = groupedData[key]!;
      return PlanDayWeekModel(
        date: date,
        planDays: plans,
      );
    }).toList();
    return result;
  }
}
