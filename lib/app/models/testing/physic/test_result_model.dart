import 'package:json_annotation/json_annotation.dart';

part 'test_result_model.g.dart';
@JsonSerializable()
class TestResultModel{
  String testName;
  int value;

  TestResultModel({required this.testName,required this.value});

  factory TestResultModel.fromJson(Map<String, dynamic> json) => _$TestResultModelFromJson(json);
//
}