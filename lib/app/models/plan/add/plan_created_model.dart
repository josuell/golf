import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/plan/add/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/theme_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';

class PlanCreatedModel {
  late DateTime? date;
  late TrainingTimePlanModel? duration;
  late PlanTrainingType navigation;
  late SectorPlanModel? sectorPlanModel;
  late ThemePlanModel? theme;
  late UnderSubThemeModel? video;
  late bool? isWeekly;

  PlanCreatedModel({
    this.date,
    this.duration,
    required this.navigation,
    this.sectorPlanModel,
    this.theme,
    this.video,
    this.isWeekly = false,
  });

  set setDate(DateTime date) {
    this.date = date;
  }

  set setDuration(TrainingTimePlanModel duration) {
    this.duration = duration;
  }

  set setNavigation(PlanTrainingType navigation) {
    this.navigation = navigation;
  }

  set setSector(SectorPlanModel? sectorPlanModel) {
    this.sectorPlanModel = sectorPlanModel;
    this.sectorPlanModel!.setThemeList = sectorPlanModel!.theme!;
  }

  set setTheme(ThemePlanModel? theme) {
    this.theme = theme;
  }

  set setVideo(UnderSubThemeModel video) {
    this.video = video;
  }

  set setWeekly(bool isWeekly) {
    this.isWeekly = isWeekly;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'date': date.toString(),
      'duration': duration!.id,
      'navigation': navigation.trainingIndex,
      'sector': sectorPlanModel!.uuid,
      'theme': theme!.uuid,
      'isWeekly': isWeekly
    };

    if (video != null) {
      data['video'] = video!.videoUuid;
    }
    return data;
  }
}
