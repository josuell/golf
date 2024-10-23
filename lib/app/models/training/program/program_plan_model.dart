import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_step_plan_model.dart';

class ProgramPlanModel {
  final int id;
  final String? uuid;
  final String name;
  final List<String> improvements;
  final String? imageUrl;
  final String stepPlanDescription;
  final List<CoachModel>? coaches;
  final List<ProgramStepPlanModel> stepPlanList;

  ProgramPlanModel({
    required this.id,
    this.uuid,
    required this.name,
    required this.improvements,
    this.imageUrl,
    required this.stepPlanDescription,
    this.coaches,
    required this.stepPlanList,
  });

  factory ProgramPlanModel.fromJson(Map<String, dynamic> json) {
    return ProgramPlanModel(
      id: json["id"],
      uuid: json["uuid"] ?? "",
      name: json["name"],
      improvements: List<String>.from(json["improvements"] as List),
      imageUrl: json["imageUrl"] ?? "",
      stepPlanDescription: json["description"],
      coaches:
          (json["coaches"] as List).map((e) => CoachModel.fromJson(e)).toList(),
      stepPlanList: (json["stepPlans"] as List)
          .map((e) => ProgramStepPlanModel.fromJson(e))
          .toList(),
    );
  }

  int planDuration() {
    int sum = 0;
    for (var stepPlan in stepPlanList) {
      sum += stepPlan.video.duration!;
    }
    return sum;
  }

  double stepCompletedInPercent() {
    var completed =
        stepPlanList.where((element) => element.video.isViewed!).length;
    return (completed / (stepPlanList.isEmpty ? 1 : stepPlanList.length)) * 100;
  }
}
