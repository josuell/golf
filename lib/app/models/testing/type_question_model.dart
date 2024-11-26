import 'package:json_annotation/json_annotation.dart';

part 'type_question_model.g.dart';
@JsonSerializable()
class TypeQuestionModel{
  String title;
  List<String> subtitle;


  TypeQuestionModel(this.title, this.subtitle);

  factory TypeQuestionModel.fromJson(Map<String, dynamic> json)=>_$TypeQuestionModelFromJson(json);
//
}