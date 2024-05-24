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
        specifications: List<String>.from(json["specifications"] as List));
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
        description: json["description"]);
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

  ProgramPlanModel({
    required this.id,
    required this.name,
    required this.improvements,
    required this.imageUrl,
  });

  factory ProgramPlanModel.fromJson(Map<String, dynamic> json) {
    return ProgramPlanModel(
      id: json["id"],
      name: json["name"],
      improvements: List<String>.from(json["improvements"] as List),
      imageUrl: json["imageUrl"],
    );
  }
}
