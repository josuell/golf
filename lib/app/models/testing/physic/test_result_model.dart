import 'package:json_annotation/json_annotation.dart';

part 'test_result_model.g.dart';
@JsonSerializable()
class TestResultModel{
  String testName;
  String? shortName;
  int value;

  TestResultModel({required this.testName,this.shortName,required this.value});

  factory TestResultModel.fromJson(Map<String, dynamic> json) => _$TestResultModelFromJson(json);
//
}