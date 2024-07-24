import 'package:inside_golf_mobile/app/models/training/training_faults/section_training_faults_model.dart';

class TrainingFaultParamsModel {
  final int? id;
  final String? uuid;
  final String? videoUrl;
  final String? thumbnail;
  final String? description;
  List<SectionTrainingFaultModel> sections = [];

  TrainingFaultParamsModel({
    this.id,
    this.uuid,
    this.videoUrl,
    this.thumbnail,
    this.description,
    required this.sections,
  });

  factory TrainingFaultParamsModel.fromJson(Map<String, dynamic> json) {
    return TrainingFaultParamsModel(
      id: json["id"] ?? 0,
      uuid: json["uuid"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      description: json["description"] ?? "",
      sections: (json["sections"] as List)
          .map((e) => SectionTrainingFaultModel.fromJson(e))
          .toList(),
    );
  }
}
