import 'package:inside_golf_mobile/app/models/plan/add/theme_plan_model.dart';

class SectorPlanModel {
  late int? id;
  late String? uuid;
  late String? title;
  List<ThemePlanModel>? theme = [];

  SectorPlanModel({
    this.id = 0,
    this.uuid = "",
    this.title = "",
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
      title: json['title'],
      theme: themeObjects,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'title': title,
      'theme': theme!.map((themeModel) => themeModel.toJson()).toList(),
    };
  }
}
