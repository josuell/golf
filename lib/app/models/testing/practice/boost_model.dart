import 'package:json_annotation/json_annotation.dart';

import 'boost.dart';
import 'detail_recommendation.dart';

part 'boost_model.g.dart';

@JsonSerializable()
class BoostModel {
  bool? error;
  String? message;
  DetailRecommendation? recommendation;
  Boost? boost;
  Boost? subscription;


  BoostModel({this.error, this.message, this.recommendation, this.boost,this.subscription});

  factory BoostModel.fromJson(Map<String, dynamic> json) => _$BoostModelFromJson(json);
}
