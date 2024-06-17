import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';

class SubProgramDetails {
  final int? id;
  final String? imageUrl;
  final String? objectif;
  final String? playerLevel;
  final String? duration;
  final String? description;
  final String? learning;
  final List<String>? needsAndMaterials;
  final List<CoachModel>? coachs;
  final VideoModel? video;
  List<ProgramPlanModel>? plans;

  SubProgramDetails({
    this.id,
    this.imageUrl,
    this.objectif,
    this.playerLevel,
    this.duration,
    this.description,
    this.learning,
    this.needsAndMaterials,
    this.coachs,
    this.video,
  });

  factory SubProgramDetails.fromJson(Map<String, dynamic> json) {
    return SubProgramDetails(
      id: json["id"] ?? 0,
      imageUrl: json["imageUrl"] ?? "",
      objectif: json["objectif"] ?? "",
      description: json["description"] ?? "",
      playerLevel: json["playerLevel"] ?? "",
      duration: json["duration"] ?? "",
      learning: json["learning"] ?? "",
      needsAndMaterials: List<String>.from(json["needsAndMaterials"] as List),
      coachs: [],
      video: json["video"] != null
          ? VideoModel.fromJson(
              json["video"],
            )
          : VideoModel(
              videoUrl: "",
              thumbnail: "",
              uuid: "",
            ),
    );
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
