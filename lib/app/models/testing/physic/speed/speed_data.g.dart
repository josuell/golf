// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speed_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpeedData _$SpeedDataFromJson(Map<String, dynamic> json) => SpeedData(
      uuid: json['uuid'] as String,
      title: json['title'] as String,
      testName: json['testName'] as String?,
      video: json['video'] == null
          ? null
          : NewVideoModel.fromJson(json['video'] as Map<String, dynamic>),
      metaData: (json['metaData'] as List<dynamic>)
          .map((e) => SpeedMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
    )
      ..description = json['description'] as String?
      ..categoryInformation = json['categoryInformation'] as String?
      ..distanceInformation = json['distanceInformation'] as String?
      ..speedInformation = json['speedInformation'] as String?;

Map<String, dynamic> _$SpeedDataToJson(SpeedData instance) => <String, dynamic>{
      'uuid': instance.uuid,
      'title': instance.title,
      'testName': instance.testName,
      'video': instance.video,
      'metaData': instance.metaData,
      'description': instance.description,
      'categoryInformation': instance.categoryInformation,
      'distanceInformation': instance.distanceInformation,
      'speedInformation': instance.speedInformation,
    };
