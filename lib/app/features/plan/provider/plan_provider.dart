import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_service.dart';
import 'package:inside_golf_mobile/app/models/plan/add/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/plan_created_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/training_data_type_model.dart';
import 'package:inside_golf_mobile/app/models/plan/percent/percent_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_dayweek_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/theme_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/video_category_model.dart';

class PlanProvider with ChangeNotifier {
  bool isLoading = false;
  final PlanService _planService = PlanService();
  bool hasError = false;
  List<TrainingTimePlanModel> planHours = [];
  TrainingDataTypeModel trainingDataPlan = TrainingDataTypeModel();
  List<ThemePlanModel> themes = [];
  List<MenuImportListModel> menuImportList = [];
  List<VideoCategoryModel> videoCategoriesList = [];
  List<VideoCategoryModel> subthemeVideoCategoryList = [];
  List<StepPlanModel> stepPlanList = [];
  List<PlanDayWeekModel> planDayWeekList = [];
  List<PlanDetailsModel> trainingOfTheDay = [];
  List<PlanDetailsModel> trainingToDo = [];
  PlanDetailsModel? currentTraining;
  List<PlanCreatedModel> preCreatedPlanData = [];

  List<PlanCreatedModel> get getCreatePlanData => preCreatedPlanData;
  List<PlanCreatedModel> listPreSavedPlan = [];

  PlanCreatedModel? selectedPlan;
  PlanCreatedModel? preSavedPlan;
  UnderSubThemeModel? videoUnderSubThemeModel;

  PercentPlanModel percentPlan = PercentPlanModel();

  bool isEditingPlan = false;

  int? editingPlanIndex;

  bool get hasNextTraining {
    return trainingToDo.isNotEmpty;
  }

  changeLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  void setVideoOnCreateTraining({UnderSubThemeModel? video}) {
    if (video != null) {
      videoUnderSubThemeModel = video;
    } else {
      videoUnderSubThemeModel = null;
    }
    notifyListeners();
  }

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  void deletePresavedPlan(int index) {
    preCreatedPlanData.removeAt(index);
    resetEditingPlanState();
  }

  void setPlanCreatedModel(PlanCreatedModel plan) {
    selectedPlan = plan;
    notifyListeners();
  }

  void setEditingPlan(int index, PlanCreatedModel plan) {
    editingPlanIndex = index;
    isEditingPlan = true;
    setPlanCreatedModel(plan);
  }

  void resetEditingPlanState() {
    selectedPlan = null;
    isEditingPlan = false;
    editingPlanIndex = null;
    notifyListeners();
  }

  void savePracticePlan(PlanCreatedModel plan) {
    addPreCreatePlanData(plan);

    resetEditingPlanState();
    setVideoOnCreateTraining(video: null);
  }

  void addPreCreatePlanData(PlanCreatedModel data) {
    preCreatedPlanData.add(data);
    isEditingPlan = false;
    notifyListeners();
  }

  void clearPreCreatedPlanData() {
    preCreatedPlanData.clear();
    notifyListeners();
  }

  Future<void> getPlans(
      {required DateTime startDate, required DateTime endDate}) async {
    try {
      changeLoading(true);
      List<PlanDayWeekModel> result = await _planService.getWeekPlans(
        startDate: startDate,
        endDate: endDate,
      );
      planDayWeekList = result;
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getTrainingsOfTheDay({required DateTime date}) async {
    try {
      changeLoading(true);
      final result = await _planService.getTrainingOfTheDay(date: date);
      trainingOfTheDay = result;
    } catch (e) {
      hasError = true;
      trainingOfTheDay = [];
    } finally {
      changeLoading(false);
    }
  }

  Future<void> deletePlans(
      {required List<PlanDetailsModel> plans, bool? isWeekly = false}) async {
    try {
      changeLoading(true);
      List<Map<String, dynamic>> planList = [];

      for (var element in plans) {
        planList.add(element.toJson(isWeekly!));
      }

      await _planService.deleteTrainingPlans(plans: planList);

      for (final element in plans) {
        trainingOfTheDay.remove(element);
      }
    } catch (e) {
      hasError = true;
      throw Exception();
    } finally {
      changeLoading(false);
    }
  }

  Future<void> deletePlansByWeekDay(
      {required PlanDayWeekModel weekPlan, bool? isWeekly = false}) async {
    try {
      changeLoading(true);
      final plansToDelete = weekPlan.allPlans;

      List<Map<String, dynamic>> planList = [];

      for (var element in plansToDelete) {
        planList.add(element.toJson(isWeekly!));
      }

      await _planService.deleteTrainingPlans(plans: planList);

      planDayWeekList.remove(weekPlan);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getPlanHours() async {
    try {
      changeLoading(true);
      planHours = await _planService.getTimePlanDuration();
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getSectorThemeData() async {
    try {
      changeLoading(true);
      trainingDataPlan = await _planService.getSectorThemePlan();
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getListVideoCategory(String videoTypeUuid) async {
    try {
      changeLoading(true);
      videoCategoriesList =
          await _planService.getListVideoCategory(videoTypeUuid);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getListSubThemeVideoCategory(
      String uuid, String category) async {
    try {
      changeLoading(true);
      subthemeVideoCategoryList =
          await _planService.getListSubThemeVideoCategory(uuid, category);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getListStepPlan(String uuid, String category) async {
    try {
      changeLoading(true);
      stepPlanList = await _planService.getStepPlanList(uuid, category);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getMenuImportList() async {
    try {
      changeLoading(true);
      menuImportList = await _planService.getMenuImportList();
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> createPlan(List<PlanCreatedModel> plans) async {
    List<Map<String, dynamic>> list = [];

    for (var element in plans) {
      list.add(element.toJson());
    }

    try {
      changeLoading(true);
      await _planService.createPlan(list);
    } catch (e) {
      hasError = true;
      throw Exception();
    } finally {
      changeLoading(false);
    }
  }

  Future<void> updateSuccessPlan(
      {required PlanDetailsModel plan, required bool isSuccessful}) async {
    try {
      changeLoading(true);
      await _planService.updateSuccessFull(
        uuid: plan.uuid!,
        isSuccessFul: isSuccessful,
      );
    } catch (e) {
      hasError = true;
      throw Exception();
    } finally {
      changeLoading(false);
    }
  }

  Future<void> updateProgress(
      {required PlanDetailsModel plan, required int countDown}) async {
    try {
      changeLoading(true);
      await _planService.updateProgress(uuid: plan.uuid!, countDown: countDown);
    } catch (e) {
      hasError = true;
      throw Exception();
    } finally {
      changeLoading(false);
    }
  }

  void changeTrainingStatus(TrainingSuccessfulStatus status) {
    currentTraining!.setSuccessfulStatus = status;
    notifyListeners();
  }

  Future<void> userProgress({
    required DateTime weekStart,
    required DateTime weekEnd,
    required GameSector gameSector,
  }) async {
    try {
      changeLoading(true);
      PercentPlanModel percentPlan = await _planService.userProgress(
        weekStart: weekStart,
        weekEnd: weekEnd,
        gameSector: gameSector,
      );
      this.percentPlan = percentPlan;
    } catch (e) {
      hasError = true;
      throw Exception();
    } finally {
      changeLoading(false);
    }
  }

  void selectTrainingToDo({
    required bool fromDay,
    required PlanDetailsModel planToPlay,
    required int planIndex,
  }) {
    trainingToDo.clear();
    notifyListeners();
    final DateTime now = DateTime.now();
    if (planIndex < trainingOfTheDay.length) {
      if (fromDay) {
        List<PlanDetailsModel> finalList = [];
        for (var i = planIndex; i < trainingOfTheDay.length; i++) {
          finalList.add(trainingOfTheDay[i]);
        }

        List<PlanDetailsModel> tempTrainingTodo = finalList.where((plan) {
          return ((plan.successfulStatus! ==
                  TrainingSuccessfulStatus.uncompleted) &&
              plan != planToPlay);
        }).toList();

        trainingToDo.addAll(tempTrainingTodo);
      } else {
        List tempTrainingTodo = planDayWeekList
            .where((plan) {
              final date = plan.date;
              return (date.year == now.year &&
                  date.month == now.month &&
                  date.day == now.day);
            })
            .expand((plan) => plan.allPlans)
            .toList();
        for (var i = planIndex; i < tempTrainingTodo.length; i++) {
          if ((tempTrainingTodo[i].successfulStatus! ==
                  TrainingSuccessfulStatus.uncompleted) &&
              tempTrainingTodo[i] != planToPlay) {
            trainingToDo.add(tempTrainingTodo[i]);
          }
        }
      }
    }

    currentTraining = planToPlay;
  }

  void nextTraining() {
    currentTraining = trainingToDo.first;
    trainingToDo.removeAt(0);
    notifyListeners();
  }
}
