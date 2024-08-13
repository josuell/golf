class PercentDataPlanModel {
  final double? totalTrainingDuration;
  final double? totalProgressPercentage;
  final double? totalRemainingDuration;

  PercentDataPlanModel({
    this.totalTrainingDuration = 0,
    this.totalProgressPercentage = 0,
    this.totalRemainingDuration = 0,
  });

  factory PercentDataPlanModel.fromJson(Map<String, dynamic> json) {
    return PercentDataPlanModel(
      totalTrainingDuration:
          double.tryParse(json["totalTrainingDuration"].toString()) ?? 0,
      totalProgressPercentage:
          double.tryParse(json["totalProgressPercentage"].toString()) ?? 0,
      totalRemainingDuration:
          double.tryParse(json["totalRemainingDuration"].toString()) ?? 0,
    );
  }
}
