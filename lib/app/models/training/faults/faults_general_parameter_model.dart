import 'package:inside_golf_mobile/app/models/training/faults/section_faults_model.dart';

class FaultGeneralParameterModel {
  final int id;
  final String uuid;
  final String videoUrl;
  final String thumbnail;
  final String description;
  List<SectionFaultModel>? sections;

  FaultGeneralParameterModel({
    required this.id,
    required this.uuid,
    required this.videoUrl,
    required this.thumbnail,
    required this.description,
  });

  factory FaultGeneralParameterModel.fromJson(Map<String, dynamic> json) {
    return FaultGeneralParameterModel(
      id: json["id"] ?? 0,
      uuid: json["uuid"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      description: json["description"] ?? "",
    );
  }
}
