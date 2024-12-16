import 'package:inside_golf_mobile/app/models/testing/physic/report_model.dart';
import 'package:json_annotation/json_annotation.dart';
part 'performance_data.g.dart';
@JsonSerializable()
class PerformanceData {
  Map<String, ReportModel> categories;
  PerformanceData({required this.categories});
  factory PerformanceData.fromJson(Map<String, dynamic> json) {
    Map<String, ReportModel> parsedCategories = {};
    json.forEach((key, value) {
      parsedCategories[key] = ReportModel.fromJson(value);
    });
    return PerformanceData(categories: parsedCategories);
  }
  Map<String, dynamic> toJson() {
    return categories.map((key, ReportModel) => MapEntry(key, ReportModel.toJson()));
  }
}