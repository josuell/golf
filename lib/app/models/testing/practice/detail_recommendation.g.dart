// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_recommendation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetailRecommendation _$DetailRecommendationFromJson(
        Map<String, dynamic> json) =>
    DetailRecommendation(
      imageUrl: json['imageUrl'] as String,
      specifications: json['specifications'] as String?,
      id: (json['id'] as num?)?.toInt(),
      uuid: json['uuid'] as String,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$DetailRecommendationToJson(
        DetailRecommendation instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
      'specifications': instance.specifications,
      'id': instance.id,
      'uuid': instance.uuid,
      'name': instance.name,
    };
