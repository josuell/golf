import 'package:json_annotation/json_annotation.dart';

part 'speed_distance.g.dart';

@JsonSerializable()
class SpeedDistance {
  final int distance;
  final String driveMax;
  final String ironMax;

  SpeedDistance(this.distance, this.driveMax, this.ironMax);

  factory SpeedDistance.fromJson(Map<String, dynamic> json) =>
      _$SpeedDistanceFromJson(json);
}
