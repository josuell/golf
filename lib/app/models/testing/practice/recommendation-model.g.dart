// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommendation-model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecommendationModel _$RecommendationModelFromJson(Map<String, dynamic> json) =>
    RecommendationModel(
      uuid: json['uuid'] as String,
      imageUrl: json['imageUrl'] as String,
      id: (json['id'] as num?)?.toInt(),
      specifications: (json['specifications'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$RecommendationModelToJson(
        RecommendationModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'imageUrl': instance.imageUrl,
      'id': instance.id,
      'specifications': instance.specifications,
      'name': instance.name,
    };
