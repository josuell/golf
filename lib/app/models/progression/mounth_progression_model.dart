class MonthProgressionModel {
  List<MonthAverageModel>? practice;
  List<MonthAverageModel>? parcours;
  List<MonthAverageModel>? physique;

  MonthProgressionModel({
    this.practice,
    this.parcours,
    this.physique,
  });

  factory MonthProgressionModel.fromJson(Map<String, dynamic> json) {
    return MonthProgressionModel(
      practice: json["practice"] != null ? (json["practice"] as List).map((json) => MonthAverageModel.fromJson(json)).toList() : null,
      parcours: json['parcours'] != null ? (json['parcours'] as List).map((json) => MonthAverageModel.fromJson(json)).toList() : null,
      physique: json['physique'] != null ? (json['physique'] as List).map((json) => MonthAverageModel.fromJson(json)).toList() : null,
    );
  }
}

class MonthAverageModel {
  late String month;
  late double? hcp;

  MonthAverageModel({
    required this.month,
    required this.hcp,
  });

  factory MonthAverageModel.fromJson(Map<String, dynamic> json) {
    return MonthAverageModel(
      month: json['month_average'] ?? "",
      hcp: json['hcp_average'] != null ? double.parse(json['hcp_average'].toString()) : null,
    );
  }
}
