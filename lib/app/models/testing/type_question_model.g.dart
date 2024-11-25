// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'type_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TypeQuestionModel _$TypeQuestionModelFromJson(Map<String, dynamic> json) =>
    TypeQuestionModel(
      (json['level'] as num).toInt(),
      json['value'] as String,
    );

Map<String, dynamic> _$TypeQuestionModelToJson(TypeQuestionModel instance) =>
    <String, dynamic>{
      'level': instance.level,
      'value': instance.value,
    };
