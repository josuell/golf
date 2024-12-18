import 'package:inside_golf_mobile/app/models/testing/home/practice_stats_model.dart';

class TestingHomeModel {
  List<PracticeStatsModel> practice = [];

  TestingHomeModel({required this.practice});

  factory TestingHomeModel.fromJson(Map<String, dynamic> json) {
    return TestingHomeModel(
      practice: (json["practice"] as List).map((e) => PracticeStatsModel.fromJson(e)).toList(),
    );
  }
}
