
import 'package:inside_golf_mobile/app/models/testing/practice/score_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'option_model.g.dart';

@JsonSerializable()
class OptionModel {
  String? uuid;
  String name;
  String? nameTestSelected;
  String? videoTitle;
  String videoUrl;
  String? thumbnail;
  ScoreModel metadata;
  double? hcp;
  int? nbTour;
  Map<String, int>? selectedScores;
  List<Map<String, int?>>? listSelectedScores;
  String? situationKey;
  int? maxScore;
bool isStroke;

  OptionModel({
    this.uuid,
    required this.name,
    this.videoTitle,
    required this.videoUrl,
    this.thumbnail,
    required this.metadata,
    this.hcp,
    this.nbTour,
    this.nameTestSelected,
    this.maxScore,
  required this.isStroke
  });

  void setMaxScore() {
    Map<String, List<int>> firstMap = metadata.metadata[0];
    List<int> firstList = firstMap.values.first;
    int maxPoints = firstList.last;
    print("length ${firstMap.length}");
    maxScore = maxPoints * firstMap.length*(nbTour??1);
  }

  factory OptionModel.fromJson(Map<String, dynamic> json) => _$OptionModelFromJson(json);
}
