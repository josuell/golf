import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/plan/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/theme_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';

class PlanCreatedModel {
  late DateTime? date;
  late TrainingTimePlanModel? duration;
  late TrainingType navigation;
  late SectorPlanModel? sectorPlanModel;
  late ThemePlanModel? theme;
  late UnderSubThemeModel? video;

  PlanCreatedModel({
    this.date,
    this.duration,
    required this.navigation,
    this.sectorPlanModel,
    this.theme,
    this.video,
  });

  set setDate(DateTime date) {
    this.date = date;
  }

  set setDuration(TrainingTimePlanModel duration) {
    this.duration = duration;
  }

  set setNavigation(TrainingType navigation) {
    this.navigation = navigation;
  }

  set setSector(SectorPlanModel sectorPlanModel) {
    this.sectorPlanModel = sectorPlanModel;
  }

  set setTheme(ThemePlanModel theme) {
    this.theme = theme;
  }

  set setVideo(UnderSubThemeModel video) {
    this.video = video;
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toString(),
      'duration': duration!.id,
      'navigation': navigation,
      'sector': sectorPlanModel!.uuid,
      'theme': theme!.uuid,
      'video': video!.uuid,
    };
  }
}
