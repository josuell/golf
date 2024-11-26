// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'testing_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestingModel _$TestingModelFromJson(Map<String, dynamic> json) => TestingModel(
      title: json['title'] as String,
      value: (json['value'] as List<dynamic>)
          .map((e) => LevelModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      comment: json['comment'] as String?,
      calculationType: json['calculationType'] as String?,
    )..levelSelected = json['levelSelected'] == null
        ? null
        : LevelModel.fromJson(json['levelSelected'] as Map<String, dynamic>);

Map<String, dynamic> _$TestingModelToJson(TestingModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'comment': instance.comment,
      'value': instance.value,
      'levelSelected': instance.levelSelected,
      'calculationType': instance.calculationType,
    };
