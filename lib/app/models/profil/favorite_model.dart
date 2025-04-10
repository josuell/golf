import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';

class FavoriteModel {
  final TrainingType? type;
  List<VideoModel>? items;

  FavoriteModel({
    this.type,
    this.items,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      type: _trainingType(json["type"]),
      items: (json["items"] as List).map((e) => VideoModel.fromJson(e)).toList(),
    );
  }

  static TrainingType _trainingType(String type) {
    switch (type) {
      case "PRO":
        return TrainingType.pro;
      case "FREE":
        return TrainingType.free;
      case "TOP10":
        return TrainingType.top10;
      case "CUSTOM_SECTION":
        return TrainingType.customSection;
      case "TRAINING_FAUTE":
        return TrainingType.trainingFaute;
      case "MORPHOTYPE":
        return TrainingType.morphotype;
      case "SPEED_TRAINING":
        return TrainingType.speedTraining;
      case "PROGRAM":
        return TrainingType.program;
      case "THEMATIC":
        return TrainingType.thematic;
      case "OTHER":
        return TrainingType.other;
      default:
        return TrainingType.other;
    }
  }
}
