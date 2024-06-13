import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/step_video_plan_model.dart';

class ProgramPlanModel {
  final int id;
  final String name;
  final List<String> improvements;
  final String imageUrl;
  final String stepPlanDescription;
  final List<CoachModel>? coaches;
  final List<StepVideoModel> videos;

  ProgramPlanModel({
    required this.id,
    required this.name,
    required this.improvements,
    required this.imageUrl,
    required this.stepPlanDescription,
    this.coaches,
    required this.videos,
  });

  factory ProgramPlanModel.fromJson(Map<String, dynamic> json) {
    return ProgramPlanModel(
      id: json["id"],
      name: json["name"],
      improvements: List<String>.from(json["improvements"] as List),
      imageUrl: json["imageUrl"],
      stepPlanDescription: json["stepPlanDescription"],
      coaches:
          (json["coaches"] as List).map((e) => CoachModel.fromJson(e)).toList(),
          
      videos: (json["videos"] as List)
          .map((e) => StepVideoModel.fromJson(e))
          .toList(),
    );
  }

  int planDuration() {
    int sum = 0;
    for (var video in videos) {
      sum += video.duration;
    }
    return sum;
  }

  double stepCompletedInPercent() {
    var completed = videos.where((element) => element.isCompleted).length;
    return (completed / videos.length) * 100;
  }
}
