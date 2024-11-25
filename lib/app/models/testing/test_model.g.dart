// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestModel _$TestModelFromJson(Map<String, dynamic> json) => TestModel(
      videoTitle: json['videoTitle'] as String,
      description: (json['description'] as List<dynamic>)
          .map((e) => TypeQuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      testing: (json['testing'] as List<dynamic>)
          .map((e) => TestingModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      videoUrl: json['videoUrl'] as String?,
      thumbnail: json['thumbnail'] as String?,
      nameTest: json['nameTest'] as String?,
    );

Map<String, dynamic> _$TestModelToJson(TestModel instance) => <String, dynamic>{
      'videoTitle': instance.videoTitle,
      'videoUrl': instance.videoUrl,
      'thumbnail': instance.thumbnail,
      'description': instance.description,
      'testing': instance.testing,
      'nameTest': instance.nameTest,
    };
