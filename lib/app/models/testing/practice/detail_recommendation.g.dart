// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_recommendation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetailRecommendation _$DetailRecommendationFromJson(
        Map<String, dynamic> json) =>
    DetailRecommendation(
      imageUrl: json['imageUrl'] as String,
      programs: (json['programs'] as List<dynamic>)
          .map((e) => RecommendationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DetailRecommendationToJson(
        DetailRecommendation instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
      'programs': instance.programs,
    };
