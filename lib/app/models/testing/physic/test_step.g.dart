// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_step.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestStep _$TestStepFromJson(Map<String, dynamic> json) => TestStep(
      uuid: json['uuid'] as String,
      title: json['title'] as String,
      testName: json['testName'] as String,
      video: json['video'] == null
          ? null
          : NewVideoModel.fromJson(json['video'] as Map<String, dynamic>),
      score: (json['score'] as num?)?.toDouble() ?? 0,
      percentage: (json['percentage'] as num?)?.toDouble() ?? 0,
      metadata: (json['metadata'] as List<dynamic>)
          .map((e) => DetailPhysicModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TestStepToJson(TestStep instance) => <String, dynamic>{
      'uuid': instance.uuid,
      'title': instance.title,
      'testName': instance.testName,
      'score': instance.score,
      'percentage': instance.percentage,
      'video': instance.video,
      'metadata': instance.metadata,
    };
