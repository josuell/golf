import 'package:json_annotation/json_annotation.dart';
part 'speed_level.g.dart';

@JsonSerializable()
class SpeedLevel {
  String type;
  String value;

  SpeedLevel({required this.type, required this.value});

  factory SpeedLevel.fromJson(Map<String, dynamic> json) => _$SpeedLevelFromJson(json);

}
