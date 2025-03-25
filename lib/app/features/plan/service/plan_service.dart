import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/constants/shared_preference_key.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_endpoint.dart';
import 'package:inside_golf_mobile/app/models/plan/add/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/training_data_type_model.dart';
import 'package:inside_golf_mobile/app/models/plan/percent/percent_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_day_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_dayweek_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/video_category_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';
import 'package:inside_golf_mobile/utils/group_list_extension.dart';
import 'package:intl/intl.dart';

import '../../../../utils/shared_preference_utils.dart';

class PlanService {
  final DioClient _api = DioClient();

  Future<void> saveDataToCache(var data, String key) async {
    try {
      await SharedPreferencesUtils.instance.setStringValue(key, data.toString());
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<TrainingTimePlanModel>> getTimePlanDuration() async {
    try {
      bool isKeyExist = await SharedPreferencesUtils.instance.isKeyExist(SharedPreferenceKey.hourPlanList);
      if (isKeyExist) {
        String data = await SharedPreferencesUtils.instance.getStringValue(SharedPreferenceKey.hourPlanList);
        List<dynamic> dataJson = json.decode(data);
        return dataJson.map((value) => TrainingTimePlanModel.fromJson(value)).toList();
      } else {
        Response response = await _api
            .dio()
            .then(
              (value) => value.get(PlanEndpoint.planDuration),
            )
            .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
        Map<String, dynamic> data = Map<String, dynamic>.from(response.data);
        List<TrainingTimePlanModel> durations = data.entries
            .map(
              (entry) => TrainingTimePlanModel.fromJson(
                {
                  "id": entry.key,
                  "duration": entry.value,
                },
              ),
            )
            .toList();
        String durationsString = List.from(durations.map((e) => e.toJsonString())).toString();
        await saveDataToCache(durationsString, SharedPreferenceKey.hourPlanList);
        return durations;
      }
    } catch (e) {
      throw Exception();
    }
  }

  Future<TrainingDataTypeModel> getSectorThemePlan() async {
    try {
      bool isKeyExist = await SharedPreferencesUtils.instance.isKeyExist(SharedPreferenceKey.sectorTheme);
      if (isKeyExist) {
        String data = await SharedPreferencesUtils.instance.getStringValue(SharedPreferenceKey.sectorTheme);
        var dataJson = json.decode(data);
        return TrainingDataTypeModel.fromJson(dataJson);
      } else {
        Response response = await _api
            .dio()
            .then(
              (value) => value.get(PlanEndpoint.sectornThemePlan),
            )
            .timeout(const Duration(seconds: ConstantValue.timeoutDuration));

        TrainingDataTypeModel trainingDataTypeModel = TrainingDataTypeModel.fromJson(response.data);
        String trainingDataToString = trainingDataTypeModel.toJsonString();
        await saveDataToCache(trainingDataToString, SharedPreferenceKey.sectorTheme);
        return trainingDataTypeModel;
      }
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<MenuImportListModel>> getMenuImportList() async {
    try {
      // bool isKeyExist = await SharedPreferencesUtils.instance.isKeyExist(SharedPreferenceKey.menuImport);
      // if (isKeyExist) {
      //   String data = await SharedPreferencesUtils.instance.getStringValue(SharedPreferenceKey.menuImport);
      //   List<dynamic> dataJson = json.decode(data);
      //   return dataJson.map((value) => MenuImportListModel.fromJson(value)).toList();
      // } else {
      Response response = await _api
          .dio()
          .then(
            (value) => value.get(PlanEndpoint.listImportVideo),
          )
          .timeout(
            const Duration(seconds: ConstantValue.timeoutDuration),
          );
      List<MenuImportListModel> menuImportList = (response.data["hydra:member"] as List).map((value) => MenuImportListModel.fromJson(value)).toList();
      // String menuImportListString = List.from(menuImportList.map((e) => e.toJsonString())).toString();
      // await saveDataToCache(menuImportListString, SharedPreferenceKey.menuImport);
      return menuImportList;
      // }
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<PlanDayWeekModel>> getWeekPlans({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final f = DateFormat("yyyy-MM-dd");
      Response response = await _api.dio().then(
            (value) => value.get(
              PlanEndpoint.weekPlans,
              queryParameters: {
                "weekStart": f.format(startDate),
                "weekEnd": f.format(endDate),
              },
            ),
          );
      final groupedData = (response.data as List).map((json) => PlanDayModel.fromJson(json)).toList().groupBy(
            (plan) => plan.trainingDate,
          );

      final result = groupedData.keys.map((key) {
        final date = DateTime.parse(key!);
        final plans = groupedData[key]!;
        return PlanDayWeekModel(
          date: date,
          planDays: plans,
        );
      }).toList();
      result.sort((a, b) => a.date.compareTo(b.date));
      return result;
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<PlanDetailsModel>> getTrainingOfTheDay({required DateTime date}) async {
    try {
      final String dateFormatted = DateFormat("yyyy-MM-dd").format(date);
      Response response = await _api.dio().then(
            (value) => value.get(
              PlanEndpoint.dayPlan,
              queryParameters: {"date": dateFormatted},
            ),
          );
      return (response.data as List).map((json) => PlanDetailsModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception();
    }
  }

  Future<void> deleteTrainingPlans({required List<Map<String, dynamic>> plans}) async {
    try {
      await _api.dio().then(
            (value) => value.delete(
              PlanEndpoint.deletePlans,
              data: plans,
            ),
          );
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<VideoCategoryModel>> getListVideoCategory(String videoTypeUuid) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(PlanEndpoint.listVideoCategory(videoTypeUuid: videoTypeUuid)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      List<dynamic> data = response.data;
      List<VideoCategoryModel> videoCategories = data.map((value) => VideoCategoryModel.fromJson(value)).toList();
      return videoCategories;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<VideoCategoryModel>> getListSubThemeVideoCategory(String uuid, String category) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(PlanEndpoint.listSubThemeVideoCategory(category: category, uuid: uuid)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      List<dynamic> data = response.data;
      List<VideoCategoryModel> videoCategories = data.map((value) => VideoCategoryModel.fromJson(value)).toList();
      return videoCategories;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<StepPlanModel>> getStepPlanList(String uuid, String category) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.get(PlanEndpoint.listStepPlan(uuid: uuid, category: category)))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      var data = response.data as List;
      List<StepPlanModel> stepPlanList = data.map((value) => StepPlanModel.fromJson(value)).toList();
      return stepPlanList;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<Response> createPlan(List<Map<String, dynamic>> plan) async {
    try {
      Response response = await _api
          .dio()
          .then((value) => value.post(PlanEndpoint.createPlan, data: plan))
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return response;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> updateSuccessFull({required String uuid, required bool isSuccessFul}) async {
    await _api
        .dio()
        .then((value) => value.post(
              PlanEndpoint.isSuccessFul,
              data: {
                "uuid": uuid,
                "isSuccessful": isSuccessFul,
              },
            ))
        .timeout(
          const Duration(seconds: ConstantValue.timeoutDuration),
        );
  }

  Future<void> updateProgress({required String uuid, required int countDown}) async {
    await _api
        .dio()
        .then(
          (value) => value.post(
            PlanEndpoint.updateProgress,
            data: {
              "uuid": uuid,
              "countdown": countDown,
            },
          ),
        )
        .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
  }

  Future<PercentPlanModel> userProgress({
    required DateTime weekStart,
    required DateTime weekEnd,
    required GameSector gameSector,
  }) async {
    try {
      Map<String, dynamic> queryParameters = {
        "weekStart": weekStart,
        "weekEnd": weekEnd,
        "gameSector": gameSector.gameSectorIndex,
      };
      Response response = await _api
          .dio()
          .then(
            (value) => value.get(
              PlanEndpoint.userProgress,
              queryParameters: queryParameters,
            ),
          )
          .timeout(const Duration(seconds: ConstantValue.timeoutDuration));
      return PercentPlanModel.fromJson(response.data!);
    } catch (e) {
      throw Exception(e);
    }
  }
}
