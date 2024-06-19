import 'package:inside_golf_mobile/app/models/training/training_faults/section_training_faults_model.dart';

class TrainingFaultParameterModel {
  final int id;
  final String uuid;
  final String videoUrl;
  final String thumbnail;
  final String description;
  List<SectionTrainingFaultModel>? sections;

  TrainingFaultParameterModel({
    required this.id,
    required this.uuid,
    required this.videoUrl,
    required this.thumbnail,
    required this.description,
  });

  factory TrainingFaultParameterModel.fromJson(Map<String, dynamic> json) {
    return TrainingFaultParameterModel(
      id: json["id"] ?? 0,
      uuid: json["uuid"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      description: json["description"] ?? "",
    );
  }
}
