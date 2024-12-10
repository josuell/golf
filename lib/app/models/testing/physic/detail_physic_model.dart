import 'package:json_annotation/json_annotation.dart';

part 'detail_physic_model.g.dart';
@JsonSerializable()
class DetailPhysicModel{
  Map<String,String> value;
  String? description;
  String? selectedValue;

  DetailPhysicModel({required this.value, this.description}){
    selectedValue = value.entries.first.value;
  }

  factory DetailPhysicModel.fromJson(Map<String, dynamic> json)=> _$DetailPhysicModelFromJson(json);

  List<String> getDropdownList() => value.values.toList();

  String getKeyFromValue() {
    try {
      for (var entry in value.entries) {
        if (entry.value == selectedValue) {
          return entry.key;
        }
      }
    } catch (e) {
      rethrow;
    }
    return '0';
  }

  double getScore() => double.parse(getKeyFromValue());
  double getPercentage() => getScore() / 10;
  String getPercentageString() => (getPercentage() * 100).toInt().toString();


}