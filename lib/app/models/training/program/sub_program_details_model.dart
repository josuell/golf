import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';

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
