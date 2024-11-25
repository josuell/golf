import 'package:inside_golf_mobile/app/models/testing/testing_model.dart';
import 'package:inside_golf_mobile/app/models/testing/type_question_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'test_model.g.dart';

@JsonSerializable()
class TestModel {
  String videoTitle;
  String? videoUrl;
  String? thumbnail;
  List<TypeQuestionModel> description;
  List<TestingModel> testing;
  String? nameTest;

  TestModel(
      {required this.videoTitle,
      required this.description,
      required this.testing,
      this.videoUrl,
      this.thumbnail,
      this.nameTest});

  factory TestModel.fromJson(Map<String, dynamic> json) => _$TestModelFromJson(json);
//
}
