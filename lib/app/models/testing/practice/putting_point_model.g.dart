// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putting_point_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PuttingPointModel _$PuttingPointModelFromJson(Map<String, dynamic> json) =>
    PuttingPointModel(
      (json['point'] as List<dynamic>)
          .map((e) => (e as Map<String, dynamic>).map(
                (k, e) => MapEntry(
                    k,
                    (e as List<dynamic>)
                        .map((e) => (e as num).toInt())
                        .toList()),
              ))
          .toList(),
    );

Map<String, dynamic> _$PuttingPointModelToJson(PuttingPointModel instance) =>
    <String, dynamic>{
      'point': instance.point,
    };
