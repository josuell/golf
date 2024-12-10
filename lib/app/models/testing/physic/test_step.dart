import 'package:inside_golf_mobile/app/models/testing/physic/detail_physic_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/new_video_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'test_step.g.dart';

@JsonSerializable()
class TestStep {
  String uuid;
  final String title;
  final String testName;
  double? score;
  double? percentage;
  NewVideoModel? video;
  final List<DetailPhysicModel>? metaData;

  String? selectedValue1;
  String? selectedValue2;

  TestStep(
      {required this.uuid,
      required this.title,
      required this.testName,
      this.video,
      this.score = 0,
      this.percentage = 0,
      this.metaData = const []});

  factory TestStep.fromJson(Map<String, dynamic> json) => _$TestStepFromJson(json);

  void setPercentage() {
    double result = 0;
    for (var scoreRange in metaData!) {
      result +=scoreRange.getScore();
    }
    score = result;
    percentage = (result / metaData!.length) * 10;
    print("percentage $percentage");
  }

  DetailPhysicModel getFirstScoreRange() => metaData![0];
  DetailPhysicModel getSecondScoreRange() => metaData![1];




//String? getPercentageString() => score.toInt().toString();
}
