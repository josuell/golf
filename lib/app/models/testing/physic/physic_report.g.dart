// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'physic_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhysicReport _$PhysicReportFromJson(Map<String, dynamic> json) => PhysicReport(
      reportAverage: (json['reportAverage'] as num).toDouble(),
      proTips: ProTips.fromJson(json['proTips'] as Map<String, dynamic>),
      casesResult: (json['casesResult'] as List<dynamic>?)
          ?.map((e) => TestStep.fromJson(e as Map<String, dynamic>))
          .toList(),
      recommendation: DetailRecommendation.fromJson(
          json['recommendation'] as Map<String, dynamic>),
      subscription: json['subscription'] == null
          ? null
          : Boost.fromJson(json['subscription'] as Map<String, dynamic>),
      hcp: (json['hcp'] as num?)?.toDouble(),
      speed: (json['speed'] as num?)?.toDouble(),
      speedDescription: json['speedDescription'] as String?,
      distanceCarry: json['distanceCarry'] == null
          ? null
          : SpeedDistance.fromJson(
              json['distanceCarry'] as Map<String, dynamic>),
      distanceTotal: json['distanceTotal'] == null
          ? null
          : SpeedDistance.fromJson(
              json['distanceTotal'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PhysicReportToJson(PhysicReport instance) =>
    <String, dynamic>{
      'reportAverage': instance.reportAverage,
      'proTips': instance.proTips,
      'casesResult': instance.casesResult,
      'recommendation': instance.recommendation,
      'subscription': instance.subscription,
      'speed': instance.speed,
      'hcp': instance.hcp,
      'speedDescription': instance.speedDescription,
      'distanceCarry': instance.distanceCarry,
      'distanceTotal': instance.distanceTotal,
    };
