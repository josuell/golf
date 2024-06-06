import 'package:inside_golf_mobile/app/models/training/foul/section_foul_model.dart';

class FoulGeneralParameterModel {
  final int id;
  final String videoUrl;
  final String thumbnail;
  final String description;
  final String uuid;
  List<SectionFoulModel>? sections;

  FoulGeneralParameterModel({
    required this.id,
    required this.videoUrl,
    required this.thumbnail,
    required this.description,
    required this.uuid,
  });

  factory FoulGeneralParameterModel.fromJson(Map<String, dynamic> json) {
    return FoulGeneralParameterModel(
      id: json["id"] ?? 0,
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      description: json["description"] ?? "",
      uuid: json["uuid"] ?? "",
    );
  }
}
