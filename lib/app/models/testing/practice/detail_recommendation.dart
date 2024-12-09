import 'package:inside_golf_mobile/app/models/testing/practice/recommendation-model.dart';
import 'package:json_annotation/json_annotation.dart';
part 'detail_recommendation.g.dart';
@JsonSerializable()
class DetailRecommendation{
  String imageUrl;
  List<RecommendationModel> programs;

  DetailRecommendation({required this.imageUrl,required this.programs});

  factory DetailRecommendation.fromJson(Map<String, dynamic> json) =>_$DetailRecommendationFromJson(json);
}