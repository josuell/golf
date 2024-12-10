// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_physic_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetailPhysicModel _$DetailPhysicModelFromJson(Map<String, dynamic> json) =>
    DetailPhysicModel(
      value: Map<String, String>.from(json['value'] as Map),
      description: json['description'] as String?,
    )..selectedValue = json['selectValue'] as String?;

Map<String, dynamic> _$DetailPhysicModelToJson(DetailPhysicModel instance) =>
    <String, dynamic>{
      'value': instance.value,
      'description': instance.description,
      'selectValue': instance.selectedValue,
    };
