import 'package:json_annotation/json_annotation.dart';

part 'new_video_model.g.dart';
@JsonSerializable()
class NewVideoModel{
  String uuid;
  String title;
  String thumbnailUrl;
  String videoUrl;

  NewVideoModel({required this.uuid,required this.title,required this.thumbnailUrl,required this.videoUrl});

  factory NewVideoModel.fromJson(Map<String, dynamic> json) => _$NewVideoModelFromJson(json);
//
}