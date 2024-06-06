import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_metadata_model.dart';

class MorphotypeDetails {
  final int id;
  final String description;
  final String videoUrl;
  final String thumbnail;
  final List<MorphoTypeMetaDataModel> metadata;
  final String professionalName;
  final String professionalImageUrl;
  final String uuid;
  factory MorphotypeDetails.fromJson(Map<String, dynamic> json) {
    return MorphotypeDetails(
      id: json["id"] ?? 0,
      description: json["description"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      professionalName: json["professional"]["fullname"] ?? "",
      professionalImageUrl: json["professional"]["imageUrl"] ?? "",
      metadata: _fetchMetaData(json["metadata"]["hydra:member"][0]),
      uuid: json["uuid"] ?? "",
    );
  }

  static _fetchMetaData(Map<String, dynamic> json) {
    try {
      List<MorphoTypeMetaDataModel> data = [];
      for (var key in json.keys) {
        data.add(MorphoTypeMetaDataModel.fromJson(
          json[key],
        ));
      }
      return data;
    } catch (e) {
      return [];
    }
  }

  MorphotypeDetails({
    required this.id,
    required this.description,
    required this.videoUrl,
    required this.thumbnail,
    required this.metadata,
    required this.professionalImageUrl,
    required this.professionalName,
    required this.uuid,
  });
}
