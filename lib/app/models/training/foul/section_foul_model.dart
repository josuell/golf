import 'package:inside_golf_mobile/app/models/training/foul/foul_model.dart';

class SectionFoulModel {
  final String title;
  final List<FoulModel> fouls;

  SectionFoulModel({
    required this.title,
    required this.fouls,
  });

  factory SectionFoulModel.fromJson(Map<String, dynamic> json) {
    return SectionFoulModel(
      title: json["title"],
      fouls:
          (json["faults"] as List).map((e) => FoulModel.fromJson(e)).toList(),
    );
  }
}
