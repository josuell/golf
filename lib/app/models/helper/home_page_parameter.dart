import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
part 'home_page_parameter.g.dart';
@JsonSerializable()
class HomePageParameter {
  final String? title;
  final List<dynamic> description;
  final String imageUrl;
  final String videoUrl;
  String? localBackgroundImagePath;
  String? localLogoImagePath;

  HomePageParameter({
    this.title,
    required this.description,
    required this.imageUrl,
    required this.videoUrl,
    this.localBackgroundImagePath = "",
    this.localLogoImagePath = "",
  });

  void setLocalPath({
    required String backgroundImagePath,
    required String logoImagePath,
  }) {
    localBackgroundImagePath = backgroundImagePath;
    localLogoImagePath = logoImagePath;
  }
  factory HomePageParameter.fromJson(Map<String, dynamic> json) => _$HomePageParameterFromJson(json);

  Map<String, dynamic> toJson()=> _$HomePageParameterToJson(this);

 /* factory HomePageParameter.fromJson(Map<String, dynamic> json) {
    return HomePageParameter(
      title: json["title"],
      description: json["description"] ?? [],
      imageUrl: json["imageUrl"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      localBackgroundImagePath: "",
      localLogoImagePath: "",
    );
  }*/
}
