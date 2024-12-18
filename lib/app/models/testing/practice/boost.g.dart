// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'boost.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Boost _$BoostFromJson(Map<String, dynamic> json) => Boost(
      id: (json['id'] as num?)?.toInt(),
      uuid: json['uuid'] as String?,
      imageUrl: json['imageUrl'] as String,
      title: json['title'] as String?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$BoostToJson(Boost instance) => <String, dynamic>{
      'id': instance.id,
      'uuid': instance.uuid,
      'imageUrl': instance.imageUrl,
      'title': instance.title,
      'isActive': instance.isActive,
    };
