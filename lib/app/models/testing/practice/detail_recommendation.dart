import 'package:json_annotation/json_annotation.dart';

part 'detail_recommendation.g.dart';

@JsonSerializable()
class DetailRecommendation {
  String imageUrl;
  String? specifications;
  int? id;
  String uuid;
  String? name;

  // List<RecommendationModel> programs;

  DetailRecommendation(
      {required this.imageUrl,
      required this.specifications,
      required this.id,
      required this.uuid,
      required this.name});

  factory DetailRecommendation.fromJson(Map<String, dynamic> json) =>
      _$DetailRecommendationFromJson(json);
}
