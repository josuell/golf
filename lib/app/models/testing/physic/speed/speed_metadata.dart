import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_level.dart';
import 'package:json_annotation/json_annotation.dart';

part 'speed_metadata.g.dart';

@JsonSerializable()
class SpeedMetadata {
  String category;
  List<String> level;
  Map<String, List<SpeedLevel>> speeds;

  SpeedMetadata({
    required this.category,
    required this.level,
    required this.speeds,
  });

  factory SpeedMetadata.fromJson(Map<String, dynamic> json) =>
      _$SpeedMetadataFromJson(json);
}
