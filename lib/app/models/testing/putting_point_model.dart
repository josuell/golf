import 'package:json_annotation/json_annotation.dart';

part 'putting_point_model.g.dart';
@JsonSerializable()
class PuttingPointModel {
  List<Map<String,List<int>>> point;


  PuttingPointModel( this.point);

  factory PuttingPointModel.fromJson(Map<String, dynamic> json) => _$PuttingPointModelFromJson(json);

}