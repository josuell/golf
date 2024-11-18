import 'package:json_annotation/json_annotation.dart';

part 'level_model.g.dart';
@JsonSerializable()
class LevelModel {
  String? uuid;
  String parcoursType;

  LevelModel(this.parcoursType, {this.uuid});

  factory LevelModel.fromJson(Map<String, dynamic> json) => _$LevelModelFromJson(json);

  Map<String, dynamic> toJson()=> _$LevelModelToJson(this);

}
