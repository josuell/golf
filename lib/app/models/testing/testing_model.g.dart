// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'testing_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestingModel _$TestingModelFromJson(Map<String, dynamic> json) => TestingModel(
      json['title'] as String,
      (json['value'] as List<dynamic>)
          .map((e) => LevelModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$TestingModelToJson(TestingModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'comment': instance.comment,
      'value': instance.value,
    };
