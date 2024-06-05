import 'package:inside_golf_mobile/app/models/training/program/step_video_plan_model.dart';

class StepPlanModel {
  final int id;
  final List<StepVideoModel> videos;

  StepPlanModel({
    required this.id,
    required this.videos,
  });

  factory StepPlanModel.fromJson(Map<String, dynamic> json) {
    return StepPlanModel(
        id: json["id"],
        videos: (json["videos"] as List)
            .map((e) => StepVideoModel.fromJson(e))
            .toList());
  }

  int durationSum() {
    int sum = 0;
    for (var element in videos) {
      sum += element.duration;
    }
    return sum;
  }

  double completedInPercent() {
    final completedCount =
        videos.where((element) => element.isCompleted).length;
    return (completedCount / videos.length) * 100;
  }
}
