import 'package:json_annotation/json_annotation.dart';

part 'speed_distance.g.dart';

@JsonSerializable()
class SpeedDistance {
  final int distance;
  final String driveMax;
  final String ironMax;
  final String toolTip;

  SpeedDistance(this.distance, this.driveMax, this.ironMax, this.toolTip);

  factory SpeedDistance.fromJson(Map<String, dynamic> json) =>
      _$SpeedDistanceFromJson(json);
}
