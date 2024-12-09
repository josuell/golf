import 'package:inside_golf_mobile/app/models/testing/practice/testing_model.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/type_question_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'test_model.g.dart';

@JsonSerializable()
class TestModel {
  String videoTitle;
  String? videoUrl;
  String? thumbnail;
  String description;
  List<TypeQuestionModel> subDescription;
  List<TestingModel> testing;
  String? nameTest;

  TestModel(
      {required this.videoTitle,
      this.videoUrl,
      this.thumbnail,
      required this.description,
      required this.subDescription,
      required this.testing,
      this.nameTest});

  factory TestModel.fromJson(Map<String, dynamic> json) =>
      _$TestModelFromJson(json);
//
}
