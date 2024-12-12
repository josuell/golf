import 'package:json_annotation/json_annotation.dart';

part 'recommendation-model.g.dart';

@JsonSerializable()
class RecommendationModel {
  String uuid;
  String imageUrl;
  int? id;
  List<String>? specifications;
  String? name;


  RecommendationModel(
      {required this.uuid,required this.imageUrl,required this.id,required this.specifications,required this.name});

  factory RecommendationModel.fromJson(Map<String, dynamic> json) =>
      _$RecommendationModelFromJson(json);
}