import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_service.dart';
import 'package:inside_golf_mobile/app/models/plan/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_created_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_dayweek_model.dart';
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
  List<PlanCreatedModel> preCreatedPlanData = [];

  List<PlanCreatedModel> get getCreatePlanData => preCreatedPlanData;
  List<PlanCreatedModel> listPlan = [];

  //plan
  late DateTime selectedDate;
  int selectedDuration = 1;
  String selectedDurationTitle = '';
  String selectedNavigation = '';
  String selectedSector = '';
  String selectedSectorTitle = '';
  String selectedTheme = '';
  String selectedThemeTitle = '';
  String selectedVideo = '';

  int? editingPlanIndex;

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

  void updateSelectedDuration(int duration, String title) {
    selectedDuration = duration;
    selectedDurationTitle = title;
    notifyListeners();
  }

  void updateSelectedSector(String sectorUuid, String title) {
    selectedSector = sectorUuid;
    selectedSectorTitle = title;
    notifyListeners();
  }

  void updateSelectedTheme(String themeUuid, String title) {
    selectedTheme = themeUuid;
    selectedThemeTitle = title;
    notifyListeners();
  }

  void updateSelectedVideo(String video) {
    selectedVideo = video;
    // notifyListeners();
  }

  void deletePresavedPlan(int index) {
    preCreatedPlanData.removeAt(index);
    notifyListeners();
  }

  void editingPresavedPlan(PlanCreatedModel updatedPlan) {
    if (editingPlanIndex != null) {
      preCreatedPlanData[editingPlanIndex!] = updatedPlan;
      notifyListeners();
    }
  }

  void setEditingPlan(int index) {
    editingPlanIndex = index;
    final plan = preCreatedPlanData[index];
    
    selectedDate = DateTime.parse(plan.date);
    selectedDurationTitle = plan.duration;
    selectedNavigation = plan.navigation;
    selectedSectorTitle = plan.sector;
    selectedThemeTitle = plan.theme;
    selectedVideo = plan.video;
    notifyListeners();
  }

  void savePlan() {
    final plan = PlanCreatedModel(
        date: selectedDate.toIso8601String(),
        duration: selectedDurationTitle,
        navigation: selectedNavigation,
        sector: selectedSectorTitle,
        theme: selectedThemeTitle,
        video: selectedVideo);

    if (editingPlanIndex != null) {
      preCreatedPlanData[editingPlanIndex!] = plan;
      editingPlanIndex = null;
    } else {
      addPreCreatePlanData(plan);
    }
    notifyListeners();
  }

  void addPreCreatePlanData(PlanCreatedModel data) {
    preCreatedPlanData.add(data);
    notifyListeners();
  }

  void clearPreCreatedPlanData() {
    preCreatedPlanData.clear();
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
    final createdPlan = PlanCreatedModel(
        date: selectedDate.toIso8601String(),
        duration: selectedDuration,
        navigation: selectedNavigation,
        sector: selectedSector,
        theme: selectedTheme,
        video: selectedVideo);

    listPlan.add(createdPlan);

    try {
      changeLoading(true);
      await _planService.createPlan(listPlan);
    } catch (e) {
      hasError = true;
    } finally {
      changeLoading(false);
      // clearCreatedPlanData();
    }
  }
}
