import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_details_model.dart';

class SubProgramModel {
  final int id;
  final String name;
  final String description;
  final String imageUrl;
  SubProgramDetails? details;
  List<ProgramPlanModel>? plans;

  SubProgramModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
  });

  factory SubProgramModel.fromJson(Map<String, dynamic> json) {
    return SubProgramModel(
        id: json["id"],
        name: json["name"],
        imageUrl: json["imageUrl"],
        description: json["description"]);
  }

  int programDuration() {
    int sum = 0;
    if (plans != null) {
      for (var plan in plans!) {
        sum += plan.planDuration();
      }
    }
    return sum;
  }

  double percentCompleted() {
    double percent = 0;
    if (plans != null) {
      for (var plan in plans!) {
        percent = plan.stepCompletedInPercent();
      }
    }

    return percent / (plans?.length ?? 1);
  }
}
