import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_level.dart';
import 'package:json_annotation/json_annotation.dart';

part 'speed_metadata.g.dart';

@JsonSerializable()
class SpeedMetadata {
  String category;
  List<String> level;
  List<Map<String, List<SpeedLevel>>> distances;

  SpeedMetadata({
    required this.category,
    required this.level,
    required this.distances,
  });

  factory SpeedMetadata.fromJson(Map<String, dynamic> json) =>
      _$SpeedMetadataFromJson(json);
}
