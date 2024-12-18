// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'boost_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BoostModel _$BoostModelFromJson(Map<String, dynamic> json) => BoostModel(
      error: json['error'] as bool?,
      message: json['message'] as String?,
      recommendation: json['recommendation'] == null
          ? null
          : DetailRecommendation.fromJson(
              json['recommendation'] as Map<String, dynamic>),
      boost: json['boost'] == null
          ? null
          : Boost.fromJson(json['boost'] as Map<String, dynamic>),
      subscription: json['subscription'] == null
          ? null
          : Boost.fromJson(json['subscription'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BoostModelToJson(BoostModel instance) =>
    <String, dynamic>{
      'error': instance.error,
      'message': instance.message,
      'recommendation': instance.recommendation,
      'boost': instance.boost,
      'subscription': instance.subscription,
    };
