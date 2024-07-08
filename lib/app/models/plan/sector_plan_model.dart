class ThemeModel {
  final int id;
  final String uuid;
  final String title;

  ThemeModel({
    required this.id,
    required this.uuid,
    required this.title,
  });

  factory ThemeModel.fromJson(Map<String, dynamic> json) {
    return ThemeModel(
      id: json['id'],
      uuid: json['uuid'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'title': title,
    };
  }
}

class SectorPlanModel {
  final int id;
  final String uuid;
  final String title;
  final List<ThemeModel> theme;

  SectorPlanModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.theme,
  });

  factory SectorPlanModel.fromJson(Map<String, dynamic> json) {
    var themeList = json['theme'] as List;
    List<ThemeModel> themeObjects = themeList.map((themeJson) => ThemeModel.fromJson(themeJson)).toList();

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
}