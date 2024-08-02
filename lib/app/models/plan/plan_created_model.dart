import 'package:inside_golf_mobile/app/models/plan/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/theme_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';

class PlanCreatedModel {
  DateTime? date;
  TrainingTimePlanModel? duration;
  late String navigation;
  late SectorPlanModel sectorPlanModel;
  ThemePlanModel? theme;
  UnderSubThemeModel? video;

  PlanCreatedModel({
    this.date,
    this.duration,
    required this.navigation,
    required this.sectorPlanModel,
    this.theme,
    this.video,
  });

  void setDate(DateTime date) {
    this.date = date;
  }

  void setDuration(TrainingTimePlanModel duration) {
    this.duration = duration;
  }

  void setNavigation(String navigation) {
    this.navigation = navigation;
  }

  void setSector(SectorPlanModel sectorPlanModel) {
    this.sectorPlanModel = sectorPlanModel;
  }

  void setTheme(ThemePlanModel theme) {
    this.theme = theme;
  }

  void setVideo(UnderSubThemeModel video) {
    this.video = video;
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toString(),
      'duration': duration!.id,
      'navigation': navigation,
      'sector': sectorPlanModel.uuid,
      'theme': theme!.uuid,
      'video': video!.uuid,
    };
  }
}
