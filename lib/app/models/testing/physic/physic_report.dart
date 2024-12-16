import 'package:inside_golf_mobile/app/models/testing/physic/pro_tips.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_distance.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/test_step.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/detail_recommendation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'physic_report.g.dart';

@JsonSerializable()
class PhysicReport {
  final double reportAverageInPercent;
  final ProTips proTips;
  final List<TestStep>? casesResult;
  /*todo:  miova class BoostModel*/
  final DetailRecommendation recommendation;
  final double? speed;
  final SpeedDistance? distanceCarry;
  final SpeedDistance? distanceTotal;
  final String? level;

  PhysicReport(
      {required this.reportAverageInPercent,
      required this.proTips,
      required this.casesResult,
      required this.recommendation,
      this.speed,
      this.distanceCarry,
      this.distanceTotal,
      this.level});

  factory PhysicReport.fromJson(Map<String, dynamic> json) =>
      _$PhysicReportFromJson(json);
}
