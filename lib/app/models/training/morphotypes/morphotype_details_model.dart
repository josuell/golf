import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_metadata_model.dart';

class MorphotypeDetails {
  final int? id;
  final String? description;
  final VideoModel? video;
  final List<MorphoTypeMetaDataModel>? metadata;
  final String? professionalName;
  final String? professionalImageUrl;
  final String? uuid;

  MorphotypeDetails({
    this.id,
    this.description,
    this.video,
    this.metadata,
    this.professionalImageUrl,
    this.professionalName,
    this.uuid,
  });

  factory MorphotypeDetails.fromJson(Map<String, dynamic> json) {
    return MorphotypeDetails(
      id: json["id"] ?? 0,
      description: json["description"] ?? "",
      video: VideoModel.fromJson(json["video"]),
      professionalName: json["professional"]["fullname"] ?? "",
      professionalImageUrl: json["professional"]["imageUrl"] ?? "",
      metadata: (json["metadata"]["hydra:member"][0]) != null
          ? (json["metadata"]["hydra:member"] as List)
              .map((json) => MorphoTypeMetaDataModel.fromJson(json))
              .toList()
          : [],
      uuid: json["uuid"] ?? "",
    );
  }
}
