// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'type_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TypeQuestionModel _$TypeQuestionModelFromJson(Map<String, dynamic> json) =>
    TypeQuestionModel(
      json['title'] as String,
      (json['subtitle'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$TypeQuestionModelToJson(TypeQuestionModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'subtitle': instance.subtitle,
    };
