// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speed_distance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpeedDistance _$SpeedDistanceFromJson(Map<String, dynamic> json) =>
    SpeedDistance(
      (json['distance'] as num).toInt(),
      json['driveMax'] as String,
      json['ironMax'] as String,
      json['toolTip'] as String,
    );

Map<String, dynamic> _$SpeedDistanceToJson(SpeedDistance instance) =>
    <String, dynamic>{
      'distance': instance.distance,
      'driveMax': instance.driveMax,
      'ironMax': instance.ironMax,
      'toolTip': instance.toolTip,
    };
