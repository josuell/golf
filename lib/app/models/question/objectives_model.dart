class QuestionObjectivesModel {
  final int id;
  final String value;
  List<ObjectiveImprovementModel> improvement = [];

  QuestionObjectivesModel({
    required this.id,
    required this.value,
    required this.improvement,
  });

  factory QuestionObjectivesModel.fromJson(Map<String, dynamic> json) {
    return QuestionObjectivesModel(
      id: json['id'],
      value: json['value'],
      improvement: (json['improvement'] as List).map((json) => ObjectiveImprovementModel.fromJson(json)).toList(),
    );
  }
}

class ObjectiveImprovementModel {
  final int? id;
  final String? value;
  List<ImprovementTypeModel>? improvementType = [];

  ObjectiveImprovementModel({
    this.id,
    this.value,
    this.improvementType,
  });

  factory ObjectiveImprovementModel.fromJson(Map<String, dynamic> json) {
    return ObjectiveImprovementModel(
      id: json['id'],
      value: json['value'],
      improvementType: (json['improvementType'] as List).map((json) => ImprovementTypeModel.fromJson(json)).toList(),
    );
  }
}

class ImprovementTypeModel {
  final int id;
  final String value;
  ImprovementTypeModel({
    required this.id,
    required this.value,
  });

  factory ImprovementTypeModel.fromJson(Map<String, dynamic> json) {
    return ImprovementTypeModel(
      id: json['id'],
      value: json['value'],
    );
  }
}
