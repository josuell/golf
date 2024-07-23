import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_service.dart';
import 'package:inside_golf_mobile/app/models/plan/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_created_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_dayweek_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/models/plan/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/video_category_model.dart';

class PlanProvider with ChangeNotifier {
  bool isLoading = false;
  final PlanService _planService = PlanService();
  bool hasError = false;
  List<TrainingTimePlanModel> planHours = [];
  List<SectorPlanModel> sectornThemePlan = [];
  List<ThemeModel> themes = [];
  List<MenuImportListModel> menuImportList = [];
  List<VideoCategoryModel> videoCategoriesList = [];
  List<VideoCategoryModel> subthemeVideoCategoryList = [];
  List<StepPlanModel> stepPlanList = [];
  List<PlanDayWeekModel> plans = [];
  List<PlanDetailsModel> trainingOfTheDay = [];
  List<PlanCreatedModel> createPlanData = [];
  List<PlanCreatedModel> get getCreatePlanData => createPlanData;
  List<PlanCreatedModel> listPlan = [];

  //plan
  late DateTime selectedDate;
  int selectedDuration = 1;
  String selectedNavigation = '';
  String selectedSector = '';
  String selectedTheme = '';
  String selectedVideo = '';

  changeLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  void updateSelectedNavigation(String navigation) {
    selectedNavigation = navigation;
    notifyListeners();
  }

  void updateSelectedDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void updateSelectedDuration(int duration) {
    selectedDuration = duration;
    notifyListeners();
  }

  void updateSelectedSector(String sector) {
    selectedSector = sector;
    notifyListeners();
  }

  void updateSelectedTheme(String theme) {
    selectedTheme = theme;
    notifyListeners();
  }

  void updateSelectedVideo(String video) {
    selectedVideo = video;
    notifyListeners();
  }

  void savePlan() {
    final plan = PlanCreatedModel(
        date: selectedDate.toIso8601String(),
        duration: selectedDuration,
        navigation: selectedNavigation,
        sector: selectedSector,
        theme: selectedTheme,
        video: selectedVideo);

    addCreatePlanData(plan);
    print("plan create: ${plan}");
  }

  void addCreatePlanData(PlanCreatedModel data) {
    createPlanData.add(data);
    notifyListeners();
  }

  void clearCreatedPlanData() {
    createPlanData.clear();
    notifyListeners();
  }

  Future<void> getPlans(
      {required String startDate, required String endDate}) async {
    try {
      changeLoading(true);
      final result = await _planService.getWeekPlans(
          startDate: startDate, endDate: endDate);
      plans = result;
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getTrainingsOfTheDay({required String date}) async {
    try {
      changeLoading(true);
      final result = await _planService.getTrainingOfTheDay(date: date);
      trainingOfTheDay = result;
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> deletePlans({required List<PlanDetailsModel> plans}) async {
    try {
      changeLoading(true);
      await _planService.deleteTrainingPlans(
        plansUuid: plans.map((plan) => plan.uuid!).toList(),
      );
      for (final plan in plans) {
        trainingOfTheDay.remove(plan);
      }
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> deletePlansByWeekDay(
      {required List<PlanDayWeekModel> plansDays}) async {
    try {
      changeLoading(true);
      final plansToDelete =
          plansDays.expand<PlanDetailsModel>((plan) => plan.allPlans).toList();
      await _planService.deleteTrainingPlans(
        plansUuid: plansToDelete.map((plan) => plan.uuid!).toList(),
      );
      for (final plan in plansDays) {
        plans.remove(plan);
      }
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

  Future<void> getSectornThemeData() async {
    try {
      changeLoading(true);
      sectornThemePlan = await _planService.getSectornThemePlan();
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
    }
  }

  void updateThemes(int sectorIndex) {
    themes = sectornThemePlan[sectorIndex].theme;
    notifyListeners();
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

  Future<void> createPlan() async {
    try {
      changeLoading(true);
      savePlan();
      await _planService.createPlan(createPlanData);

      listPlan.addAll(createPlanData);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
      clearCreatedPlanData();
    }
  }
}
