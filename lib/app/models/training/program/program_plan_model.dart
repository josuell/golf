import 'package:inside_golf_mobile/app/models/training/program/step_plan_model.dart';

class ProgramPlanModel {
  final int id;
  final String name;
  final List<String> improvements;
  final String imageUrl;
  final List<StepPlanModel> steps;

  ProgramPlanModel({
    required this.id,
    required this.name,
    required this.improvements,
    required this.imageUrl,
    required this.steps,
  });

  factory ProgramPlanModel.fromJson(Map<String, dynamic> json) {
    return ProgramPlanModel(
      id: json["id"],
      name: json["name"],
      improvements: List<String>.from(json["improvements"] as List),
      imageUrl: json["imageUrl"],
      steps: (json["stepPlans"] as List)
          .map((e) => StepPlanModel.fromJson(e))
          .toList(),
    );
  }

  int planDuration() {
    int sum = 0;
    for (var step in steps) {
      sum += step.durationSum();
    }
    return sum;
  }

  double stepCompletedInPercent() {
    double percentSum = 0;
    for (var step in steps) {
      percentSum += step.completedInPercent();
    }

    return percentSum / steps.length;
  }
}
