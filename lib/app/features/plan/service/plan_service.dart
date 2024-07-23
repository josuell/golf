import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_endpoint.dart';
import 'package:inside_golf_mobile/app/models/plan/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_created_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_day_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_dayweek_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/models/plan/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/video_category_model.dart';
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

  Future<List<PlanDetailsModel>> getTrainingOfTheDay(
      {required String date}) async {
    Response response = await _api.dio().then(
          (value) => value.get(
            PlanEndpoint.dayPlan,
            queryParameters: {"date": date},
          ),
        );
    return (response.data as List)
        .map((json) => PlanDetailsModel.fromJson(json))
        .toList();
  }

  Future<void> deleteTrainingPlans({required List<String> plansUuid}) async {
    await _api.dio().then(
          (value) => value.post(
            PlanEndpoint.deletePlans,
            data: plansUuid.map((uuid) => {"uuid": uuid}).toList(),
          ),
        );
  }

  Future<List<VideoCategoryModel>> getListVideoCategory(
      String videoTypeUuid) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(
              PlanEndpoint.listVideoCategory(videoTypeUuid: videoTypeUuid)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        List<VideoCategoryModel> videoCategories =
            data.map((value) => VideoCategoryModel.fromJson(value)).toList();
        return videoCategories;
      } else {
        throw Exception('Failed to load getListVideoCategory');
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<VideoCategoryModel>> getListSubThemeVideoCategory(
      String uuid, String category) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(PlanEndpoint.listSubThemeVideoCategory(
              category: category, uuid: uuid)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        List<VideoCategoryModel> videoCategories =
            data.map((value) => VideoCategoryModel.fromJson(value)).toList();
        return videoCategories;
      } else {
        throw Exception('Failed to load getListSubThemeVideoCategory');
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<StepPlanModel>> getStepPlanList(
      String uuid, String category) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value
              .get(PlanEndpoint.listStepPlan(uuid: uuid, category: category)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      if (response.statusCode == 200) {
        var data = response.data as List;
        List<StepPlanModel> stepPlanList =
            data.map((value) => StepPlanModel.fromJson(value)).toList();
        return stepPlanList;
      } else {
        throw Exception('Failed to load getStepPlanList');
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<Response> createPlan(PlanCreatedModel plan) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.post(PlanEndpoint.createPlan(plan: plan)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception('Failed to create plan');
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
