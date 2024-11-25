// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommendation-model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecommendationModel _$RecommendationModelFromJson(Map<String, dynamic> json) =>
    RecommendationModel(
      name: json['name'] as String,
      uuid: json['uuid'] as String,
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$RecommendationModelToJson(
        RecommendationModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'uuid': instance.uuid,
      'imageUrl': instance.imageUrl,
    };
