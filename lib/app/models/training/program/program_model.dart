import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/models/utils/video_model.dart';

class ProgramModel {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> specifications;
  List<SubProgramModel> subPrograms = [];

  ProgramModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.specifications,
  });

  factory ProgramModel.fromJson(Map<String, dynamic> json) {
    return ProgramModel(
      id: json["id"],
      name: json["name"],
      imageUrl: json["imageUrl"],
      specifications: List<String>.from(
        json["specifications"] as List,
      ),
    );
  }
}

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
      description: json["description"],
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

class SubProgramDetails {
  final String objectif;
  final String playerLevel;
  final String duration;
  final String learning;
  final List<String> needsAndMaterials;
  final List<CoachModel> coachs;
  final VideoModel video;

  SubProgramDetails({
    required this.objectif,
    required this.playerLevel,
    required this.duration,
    required this.learning,
    required this.needsAndMaterials,
    required this.coachs,
    required this.video,
  });

  factory SubProgramDetails.fromJson(Map<String, dynamic> json) {
    return SubProgramDetails(
      objectif: json["objectif"],
      playerLevel: json["playerLevel"],
      duration: json["duration"],
      learning: json["learning"],
      needsAndMaterials: List<String>.from(json["needsAndMaterials"] as List),
      coachs: [],
      video: VideoModel.fromJson(json["video"]),
    );
  }
}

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

class StepVideoModel {
  final int id;
  final String title;
  final int duration;
  final bool isViewed;
  final bool isCompleted;

  StepVideoModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.isViewed,
    required this.isCompleted,
  });

  factory StepVideoModel.fromJson(Map<String, dynamic> json) {
    return StepVideoModel(
      id: json["id"],
      title: json["title"],
      duration: json["duration"],
      isViewed: json["isViewed"],
      isCompleted: json["isCompleted"],
    );
  }
}
