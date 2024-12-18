import 'package:json_annotation/json_annotation.dart';

import 'level_model.dart';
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
