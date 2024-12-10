// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_physic_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScoreRangeModel _$DetailPhysicModelFromJson(Map<String, dynamic> json) =>
    ScoreRangeModel(
      value: Map<String, String>.from(json['value'] as Map),
      description: json['description'] as String?,
    )..selectedValue = json['selectValue'] as String?;

Map<String, dynamic> _$DetailPhysicModelToJson(ScoreRangeModel instance) =>
    <String, dynamic>{
      'value': instance.value,
      'description': instance.description,
      'selectValue': instance.selectedValue,
    };
