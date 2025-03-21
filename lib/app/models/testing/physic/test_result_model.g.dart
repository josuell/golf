// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestResultModel _$TestResultModelFromJson(Map<String, dynamic> json) =>
    TestResultModel(
      testName: json['testName'] as String,
      shortName: json['shortName'] as String?,
      value: (json['value'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$TestResultModelToJson(TestResultModel instance) =>
    <String, dynamic>{
      'testName': instance.testName,
      'shortName': instance.shortName,
      'value': instance.value,
    };
