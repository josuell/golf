import 'package:inside_golf_mobile/app/models/training/morphotypes/trajectory_model.dart';

class MorphotypeModel {
  final int id;
  final String title;
  final String imageUrl;
  List<TrajectoryModel>? trajectories;
  factory MorphotypeModel.fromJson(Map<String, dynamic> json) {
    return MorphotypeModel(
        id: json["id"] ?? 0,
        title: json["title"] ?? "",
        imageUrl: json["imageUrl"] ?? "");
  }

  MorphotypeModel({
    required this.id,
    required this.title,
    required this.imageUrl,
  });
}
