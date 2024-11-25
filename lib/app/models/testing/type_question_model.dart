import 'package:json_annotation/json_annotation.dart';

part 'type_question_model.g.dart';
@JsonSerializable()
class TypeQuestionModel{
  int level;
  String value;

  TypeQuestionModel(this.level, this.value);

  factory TypeQuestionModel.fromJson(Map<String, dynamic> json)=>_$TypeQuestionModelFromJson(json);
//
}