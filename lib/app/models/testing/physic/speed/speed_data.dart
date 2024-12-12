import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_metadata.dart';
import 'package:json_annotation/json_annotation.dart';

import '../new_video_model.dart';
part 'speed_data.g.dart';

@JsonSerializable()
class SpeedData {
  String uuid;
  String title;
  String? testName;
  NewVideoModel? video;
  List<SpeedMetadata> metaData;

  SpeedData({
    required this.uuid,
    required this.title,
    this.testName,
    this.video,
    required this.metaData,
  });

  factory SpeedData.fromJson(Map<String, dynamic> json) => _$SpeedDataFromJson(json);

}