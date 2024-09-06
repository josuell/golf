import 'package:inside_golf_mobile/app/models/plan/add/theme_plan_model.dart';

class SectorPlanModel {
  late int? id;
  late String? uuid;
  late String? sector;
  List<ThemePlanModel>? theme = [];

  SectorPlanModel({
    this.id = 0,
    this.uuid = "",
    this.sector = "",
    this.theme,
  });

  set setThemeList(List<ThemePlanModel> list) {
    theme = list;
  }

  factory SectorPlanModel.fromJson(Map<String, dynamic> json) {
    var themeList = json['theme'] as List;
    List<ThemePlanModel> themeObjects = themeList
        .map((themeJson) => ThemePlanModel.fromJson(themeJson))
        .toList();

    return SectorPlanModel(
      id: json['id'],
      uuid: json['uuid'],
      sector: json['sector'],
      theme: themeObjects,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'sector': sector,
      'theme': theme!.map((themeModel) => themeModel.toJson()).toList(),
    };
  }
}
