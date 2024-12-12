// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'physic_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhysicModel _$PhysicModelFromJson(Map<String, dynamic> json) => PhysicModel(
      description: json['description'] as String?,
      video: NewVideoModel.fromJson(json['video'] as Map<String, dynamic>),
      sectors: (json['sectors'] as List<dynamic>)
          .map((e) => SectorModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PhysicModelToJson(PhysicModel instance) =>
    <String, dynamic>{
      'description': instance.description,
      'video': instance.video,
      'sectors': instance.sectors,
    };
