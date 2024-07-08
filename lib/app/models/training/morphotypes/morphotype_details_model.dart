import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_metadata_model.dart';

class MorphotypeDetails {
  final int? id;
  final String? description;
  final String? videoUrl;
  final String? thumbnail;
  final List<MorphoTypeMetaDataModel>? metadata;
  final String? professionalName;
  final String? professionalImageUrl;
  final String? uuid;

  MorphotypeDetails({
    this.id,
    this.description,
    this.videoUrl,
    this.thumbnail,
    this.metadata,
    this.professionalImageUrl,
    this.professionalName,
    this.uuid,
  });

  factory MorphotypeDetails.fromJson(Map<String, dynamic> json) {
    return MorphotypeDetails(
      id: json["id"] ?? 0,
      description: json["description"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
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
