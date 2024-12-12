// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_step.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestStep _$TestStepFromJson(Map<String, dynamic> json) => TestStep(
      uuid: json['uuid'] as String?,
      title: json['title'] as String,
      testName: json['testName'] as String,
      video: json['video'] == null
          ? null
          : NewVideoModel.fromJson(json['video'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String? ?? "",
      score: (json['score'] as num?)?.toDouble() ?? 0,
      percentage: (json['percentage'] as num?)?.toDouble() ?? 0,
      metaData: (json['metaData'] as List<dynamic>?)
              ?.map((e) => ScoreRangeModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    )
      ..selectedValue1 = json['selectedValue1'] as String?
      ..selectedValue2 = json['selectedValue2'] as String?;

Map<String, dynamic> _$TestStepToJson(TestStep instance) => <String, dynamic>{
      'uuid': instance.uuid,
      'title': instance.title,
      'testName': instance.testName,
      'imageUrl': instance.imageUrl,
      'score': instance.score,
      'percentage': instance.percentage,
      'video': instance.video,
      'metaData': instance.metaData,
      'selectedValue1': instance.selectedValue1,
      'selectedValue2': instance.selectedValue2,
    };
