import 'package:inside_golf_mobile/app/models/testing/physic/score_range_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/new_video_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'test_step.g.dart';

@JsonSerializable()
class TestStep {
  String? uuid;
  final String title;
  final String testName;
  String imageUrl;
  double? score;
  double? percentage;
  NewVideoModel? video;
  List<ScoreRangeModel>? metaData;

  String? selectedValue1;
  String? selectedValue2;

  TestStep(
      {required this.uuid,
      required this.title,
      required this.testName,
      this.video,
      this.imageUrl = "",
      this.score = 0,
      this.percentage = 0,
      this.metaData = const []});

  factory TestStep.fromJson(Map<String, dynamic> json) => _$TestStepFromJson(json);

  void setPercentage({int? genderId}) {
    double result = 0;
    int length = metaData!.length;
    if (genderId != null) {
      result = metaData![genderId].getScore();
      print("result $result");
      length = 1;
    } else {
      for (var scoreRange in metaData!) {
        result += scoreRange.getScore();
      }
    }
    score = result;
    percentage = (result / length) * 10;
    print("percentage $percentage");
  }
}
