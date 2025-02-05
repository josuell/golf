import 'package:inside_golf_mobile/app/models/testing/physic/pro_tips.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_distance.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/test_step.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/detail_recommendation.dart';
import 'package:json_annotation/json_annotation.dart';

import '../practice/boost.dart';

part 'physic_report.g.dart';

@JsonSerializable()
class PhysicReport {
  final double reportAverage;
  final ProTips proTips;
  final List<TestStep>? casesResult;
  final DetailRecommendation recommendation;
  final Boost? subscription;
  final double? speed;
  final double? hcp;
  final String? speedDescription;
  final SpeedDistance? distanceCarry;
  final SpeedDistance? distanceTotal;

  PhysicReport(
      {required this.reportAverage,
      required this.proTips,
      required this.casesResult,
      required this.recommendation,
      required this.subscription,
        this.hcp,
      this.speed,
      this.speedDescription,
      this.distanceCarry,
      this.distanceTotal});

  factory PhysicReport.fromJson(Map<String, dynamic> json) =>
      _$PhysicReportFromJson(json);

  String getSpeedString() => speed!.toInt().toString();

  String getDistanceCarry() => distanceCarry!.distance.toInt().toString();

  String getDistanceTotalString() => distanceTotal!.distance.toInt().toString();

  String getDriverCarry() => distanceCarry!.driveMax;

  String getIronSeven() => distanceCarry!.ironMax;

  String getDriverTotal() => distanceTotal!.driveMax;

  String getCarryTooltip() => distanceCarry!.toolTip;

  String getTotalTooltip() => distanceTotal!.toolTip;
}
