// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'option_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OptionModel _$OptionModelFromJson(Map<String, dynamic> json) => OptionModel(
      uuid: json['uuid'] as String?,
      name: json['name'] as String,
      videoTitle: json['videoTitle'] as String?,
      videoUrl: json['videoUrl'] as String,
      thumbnail: json['thumbnail'] as String?,
      metadata: ScoreModel.fromJson(json['metadata'] as Map<String, dynamic>),
      hcp: (json['hcp'] as num?)?.toDouble(),
      nbTour: (json['nbTour'] as num?)?.toInt(),
      nameTestSelected: json['nameTestSelected'] as String?,
      maxScore: (json['maxScore'] as num?)?.toInt(),
      calculationType: json['calculationType'] as String?,
    )
      ..selectedScores = (json['selectedScores'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      )
      ..listSelectedScores = (json['listSelectedScores'] as List<dynamic>?)
          ?.map((e) => Map<String, int>.from(e as Map))
          .toList()
      ..situationKey = json['situationKey'] as String?;

Map<String, dynamic> _$OptionModelToJson(OptionModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'name': instance.name,
      'nameTestSelected': instance.nameTestSelected,
      'videoTitle': instance.videoTitle,
      'videoUrl': instance.videoUrl,
      'thumbnail': instance.thumbnail,
      'metadata': instance.metadata,
      'hcp': instance.hcp,
      'nbTour': instance.nbTour,
      'selectedScores': instance.selectedScores,
      'listSelectedScores': instance.listSelectedScores,
      'situationKey': instance.situationKey,
      'maxScore': instance.maxScore,
      'calculationType': instance.calculationType,
    };
