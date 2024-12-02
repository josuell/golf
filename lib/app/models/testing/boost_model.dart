import 'package:inside_golf_mobile/app/models/testing/detail_recommendation.dart';
import 'package:json_annotation/json_annotation.dart';

import 'boost.dart';
part 'boost_model.g.dart';
@JsonSerializable()
class BoostModel{
  bool error;
  String message;
  DetailRecommendation recommendation;
  Boost boost;

  BoostModel({required this.error,required this.message,required this.recommendation,required this.boost});

  factory BoostModel.fromJson(Map<String, dynamic> json) => _$BoostModelFromJson(json);
//
}