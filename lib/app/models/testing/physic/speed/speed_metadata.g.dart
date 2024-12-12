// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speed_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpeedMetadata _$SpeedMetadataFromJson(Map<String, dynamic> json) =>
    SpeedMetadata(
      category: json['category'] as String,
      level: (json['level'] as List<dynamic>).map((e) => e as String).toList(),
      distances: (json['distances'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
            k,
            (e as List<dynamic>)
                .map((e) => SpeedLevel.fromJson(e as Map<String, dynamic>))
                .toList()),
      ),
    );

Map<String, dynamic> _$SpeedMetadataToJson(SpeedMetadata instance) =>
    <String, dynamic>{
      'category': instance.category,
      'level': instance.level,
      'distances': instance.distances,
    };
