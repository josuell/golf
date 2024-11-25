import 'package:json_annotation/json_annotation.dart';

part 'recommendation-model.g.dart';

@JsonSerializable()
class RecommendationModel {
  String name;
  String uuid;
  String imageUrl;

  RecommendationModel({required this.name, required this.uuid, required this.imageUrl});

  factory RecommendationModel.fromJson(Map<String, dynamic> json) =>
      _$RecommendationModelFromJson(json);
}
