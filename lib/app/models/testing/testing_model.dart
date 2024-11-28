import 'package:inside_golf_mobile/app/models/testing/level_model.dart';
import 'package:json_annotation/json_annotation.dart';
part 'testing_model.g.dart';

@JsonSerializable()
class TestingModel {
  String title;
  String? comment;
  List<LevelModel> value;
  LevelModel? levelSelected;

  TestingModel({required this.title,required this.value, this.comment});

  factory TestingModel.fromJson(Map<String, dynamic> json) => _$TestingModelFromJson(json);
}
