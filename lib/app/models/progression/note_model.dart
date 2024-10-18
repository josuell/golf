import 'package:inside_golf_mobile/app/models/helper/audio_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';

class NoteModel {
  List<String> advices = [];
  List<AudioModel> audios = [];
  List<UnderSubThemeModel> videos = [];

  NoteModel({
    required this.advices,
    required this.audios,
    required this.videos,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      advices: json["advices"] != null
          ? (json["advices"] as List).map((e) => e.toString()).toList()
          : [],
      audios: (json["audios"] as List).isNotEmpty
          ? (json["audios"] as List).map((e) => AudioModel.fromJson(e)).toList()
          : [],
      videos: (json["videos"] as List).isNotEmpty
          ? (json["videos"] as List)
              .map((e) => UnderSubThemeModel.fromJson(e))
              .toList()
          : [],
    );
  }
}
