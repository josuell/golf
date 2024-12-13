// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewVideoModel _$NewVideoModelFromJson(Map<String, dynamic> json) =>
    NewVideoModel(
      uuid: json['uuid'] as String,
      title: json['title'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      videoUrl: json['videoUrl'] as String,
    );

Map<String, dynamic> _$NewVideoModelToJson(NewVideoModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'title': instance.title,
      'thumbnailUrl': instance.thumbnailUrl,
      'videoUrl': instance.videoUrl,
    };
