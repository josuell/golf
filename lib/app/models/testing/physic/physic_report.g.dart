// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'physic_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhysicReport _$PhysicReportFromJson(Map<String, dynamic> json) => PhysicReport(
      reportAverageInPercent:
          (json['reportAverageInPercent'] as num).toDouble(),
      proTips: ProTips.fromJson(json['proTips'] as Map<String, dynamic>),
      casesResult: (json['casesResult'] as List<dynamic>)
          .map((e) => TestStep.fromJson(e as Map<String, dynamic>))
          .toList(),
      recommendation: DetailRecommendation.fromJson(
          json['recommendation'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PhysicReportToJson(PhysicReport instance) =>
    <String, dynamic>{
      'reportAverageInPercent': instance.reportAverageInPercent,
      'proTips': instance.proTips,
      'casesResult': instance.casesResult,
      'recommendation': instance.recommendation,
    };
