import 'package:json_annotation/json_annotation.dart';

part 'detail_physic_model.g.dart';
@JsonSerializable()
class DetailPhysicModel{
  Map<String,String> value;
  String? description;

  String? selectValue;

  DetailPhysicModel({required this.value, this.description}){
    selectValue = value.entries.first.value;
  }

  factory DetailPhysicModel.fromJson(Map<String, dynamic> json)=> _$DetailPhysicModelFromJson(json);


//
}