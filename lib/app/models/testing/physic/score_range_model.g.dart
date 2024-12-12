// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'score_range_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScoreRangeModel _$ScoreRangeModelFromJson(Map<String, dynamic> json) =>
    ScoreRangeModel(
      value: Map<String, String>.from(json['value'] as Map),
      description: json['description'] as String?,
    )..selectedValue = json['selectedValue'] as String?;

Map<String, dynamic> _$ScoreRangeModelToJson(ScoreRangeModel instance) =>
    <String, dynamic>{
      'value': instance.value,
      'description': instance.description,
      'selectedValue': instance.selectedValue,
    };
