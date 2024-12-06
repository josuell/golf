import 'package:inside_golf_mobile/app/models/testing/physic/detail_physic_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/new_video_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'test_step.g.dart';

@JsonSerializable()
class TestStep {
  String uuid;
  final String title;
  final String testName;
  double score;
  double? percentage;
  NewVideoModel? video;
  final List<DetailPhysicModel> metadata;

  TestStep(
      {required this.uuid,
      required this.title,
      required this.testName,
      this.video,this.score=0,
  this.percentage=0,
      required this.metadata});

  factory TestStep.fromJson(Map<String, dynamic> json) => _$TestStepFromJson(json);

  void setPercentage() {
/*alaina le point mfanaraka amle selectionne/ 100
* pourchaque metadata (sum(alaina le point mfanaraka amle selectionne )/metadata.length )/100*/
    // if(selectValue!=null) {
    //   double note = double.parse(getKeyFromValue(selectValue!,value));
    //   score +=note;
    // }
    //
    // // int firstValue = metadata.indexOf(selectedValue!) * 10;
    // // int secondValue = dropDownList2.indexOf(selectedValue!) * 10;
    // score = score/value.length;
    percentage = score / 100;

  }

  String getKeyFromValue(String value,Map<String,String> map) {
    try{
      for (var entry in map.entries) {
        if (entry.value == value) {
          return entry.key;
        }
      }

    }catch(e){
      rethrow;
    }
    return '';
  }

  String? getPercentageString() => score.toInt().toString();

//


}
