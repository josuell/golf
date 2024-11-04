import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/progression/note_model.dart';

class ProgressionNoteModel {
  int? id;
  String? uuid;
  String? name;
  ProgressionNoteType? noteType;
  NoteModel? details;

  ProgressionNoteModel({
    this.id = 0,
    this.uuid = "",
    this.name = "",
    this.noteType = ProgressionNoteType.position,
    this.details,
  });

  ProgressionNoteModel.fromJson(Map<String, dynamic> json) {
    id = json["id"] ?? 0;
    uuid = json["uuid"] ?? "";
    name = json["name"] ?? "";
    noteType = _progressionNoteType(json["sectionId"] ?? 1);
    details = NoteModel.fromJson(json["details"]);
  }

  ProgressionNoteType _progressionNoteType(int sectionId) {
    switch (sectionId) {
      case 1:
        return ProgressionNoteType.position;
      case 2:
        return ProgressionNoteType.movement;
      case 3:
        return ProgressionNoteType.exerciseAndDrill;
      default:
        return ProgressionNoteType.position;
    }
  }
}
