import 'package:inside_golf_mobile/app/models/testing/physic/new_video_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/sector_model.dart';
import 'package:json_annotation/json_annotation.dart';
part 'physic_model.g.dart';
@JsonSerializable()
class PhysicModel{
  String? description;
  NewVideoModel video;
  List<SectorModel> sectors;

  PhysicModel({this.description,required this.video,required this.sectors});

  factory PhysicModel.fromJson(Map<String, dynamic> json)=> _$PhysicModelFromJson(json);
//
}