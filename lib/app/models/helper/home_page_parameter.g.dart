// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_page_parameter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomePageParameter _$HomePageParameterFromJson(Map<String, dynamic> json) =>
    HomePageParameter(
      title: json['title'] as String?,
      description: json['description'] as List<dynamic>,
      imageUrl: json['imageUrl'] as String,
      videoUrl: json['videoUrl'] as String,
      localBackgroundImagePath:
          json['localBackgroundImagePath'] as String? ?? "",
      localLogoImagePath: json['localLogoImagePath'] as String? ?? "",
    );

Map<String, dynamic> _$HomePageParameterToJson(HomePageParameter instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'videoUrl': instance.videoUrl,
      'localBackgroundImagePath': instance.localBackgroundImagePath,
      'localLogoImagePath': instance.localLogoImagePath,
    };
