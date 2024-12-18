
import 'package:json_annotation/json_annotation.dart';
part 'score_model.g.dart';
@JsonSerializable()
class ScoreModel{
  List<Map<String,List<int>>> metadata;
  List<Map<String,String>> situation;


  ScoreModel({required this.metadata, required this.situation});

  factory ScoreModel.fromJson(Map<String, dynamic> json) => _$ScoreModelFromJson(json);
}