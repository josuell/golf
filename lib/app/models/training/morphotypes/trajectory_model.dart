import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_details_model.dart';

class TrajectoryModel {
  final int id;
  final String title;
  final String imageUrl;
  MorphotypeDetails? details;
  TrajectoryModel({
    required this.id,
    required this.title,
    required this.imageUrl,
  });
  factory TrajectoryModel.fromJson(Map<String, dynamic> json) {
    return TrajectoryModel(
        id: json["id"] ?? 0,
        title: json["title"] ?? "",
        imageUrl: json["imageUrl"] ?? "");
  }
}
