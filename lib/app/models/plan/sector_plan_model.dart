import 'package:equatable/equatable.dart';
import 'package:inside_golf_mobile/app/models/plan/theme_plan_model.dart';

class SectorPlanModel extends Equatable {
  final int id;
  final String uuid;
  final String title;
  final List<ThemePlanModel> theme;

  const SectorPlanModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.theme,
  });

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
      'theme': theme.map((themeModel) => themeModel.toJson()).toList(),
    };
  }

  @override
  List<Object> get props => [id, uuid, title, theme];
}
