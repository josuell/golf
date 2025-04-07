import 'package:json_annotation/json_annotation.dart';

part 'faq_model.g.dart';
@JsonSerializable()
class FaqModel{
  int id;
  String title;
  String content;
  String uuid;
  int priority;

  FaqModel({required this.id,required this.title,required this.content,required this.uuid,required this.priority});

  factory FaqModel.fromJson(Map<String, dynamic> json) => _$FaqModelFromJson(json);
//
}