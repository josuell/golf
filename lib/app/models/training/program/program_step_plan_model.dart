import 'package:inside_golf_mobile/app/models/training/program/step_video_plan_model.dart';

class ProgramStepPlanModel {
  final int id;
  final String uuid;
  final String description;
  final StepVideoModel video;
  final String name;
  final String? form;

  ProgramStepPlanModel({
    required this.id,
    required this.uuid,
    required this.description,
    required this.video,
    required this.name,
    this.form = "",
  });

  factory ProgramStepPlanModel.fromJson(Map<String, dynamic> json) {
    return ProgramStepPlanModel(
      id: json["id"] ?? 0,
      uuid: json["uuid"] ?? "",
      description: json["description"] ?? "",
      video: StepVideoModel.fromJson(json["video"]),
      name: json["name"] ?? "",
      form: json["fiche"] ?? "",
    );
  }
}
