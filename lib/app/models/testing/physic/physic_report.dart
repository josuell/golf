import 'package:inside_golf_mobile/app/models/testing/physic/pro_tips.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/test_step.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/recommendation-model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'physic_report.g.dart';

@JsonSerializable()
class PhysicReport {
  final double reportAverageInPercent;
  final ProTips proTips;
  final List<TestStep> casesResult;
  final RecommendationModel recommendation;

  PhysicReport(
      {required this.reportAverageInPercent,
      required this.proTips,
      required this.casesResult,
      required this.recommendation});

  factory PhysicReport.fromJson(Map<String, dynamic> json) =>
      _$PhysicReportFromJson(json);
}
