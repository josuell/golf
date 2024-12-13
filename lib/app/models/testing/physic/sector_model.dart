import 'package:json_annotation/json_annotation.dart';

part 'sector_model.g.dart';
@JsonSerializable()
class SectorModel{
  String uuid;
  String title;
  String imageUrl;
  SectorModel({required this.uuid,required this.title,required this.imageUrl});

  factory SectorModel.fromJson(Map<String, dynamic> json)=> _$SectorModelFromJson(json);
//
}