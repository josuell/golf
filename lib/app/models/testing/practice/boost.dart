import 'package:json_annotation/json_annotation.dart';

part 'boost.g.dart';
@JsonSerializable()
class Boost{
  int? id;
  String? uuid;
  String imageUrl;
  String? title;
  bool? isActive;

  Boost({ this.id, this.uuid,required this.imageUrl, this.title, this.isActive});

  factory Boost.fromJson(Map<String, dynamic> json)=> _$BoostFromJson(json);
//
}