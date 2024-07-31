import 'package:equatable/equatable.dart';
import 'package:inside_golf_mobile/app/models/plan/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/theme_plan_model.dart';

class PlanCreatedModel extends Equatable {
  late DateTime date;
  late dynamic duration;
  late String navigation;
  late SectorPlanModel sectorPlanModel;
  ThemePlanModel? theme;
  String? video;

  PlanCreatedModel({
    required this.date,
    required this.duration,
    required this.navigation,
    required this.sectorPlanModel,
    this.theme,
    this.video,
  });

  @override
  List<Object> get props =>
      [date, duration, navigation, sectorPlanModel, theme!, video!];

  void setDate(DateTime date) {
    this.date = date;
  }

  void setDuration(dynamic duration) {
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

  void setVideo(String video) {
    this.video = video;
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toString(),
      'duration': duration,
      'navigation': navigation,
      'sector': sectorPlanModel.uuid,
      'theme': theme!.uuid,
      'video': video,
    };
  }
}
