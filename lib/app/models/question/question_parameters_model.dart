import 'package:inside_golf_mobile/utils/format_string_utils.dart';

class SectionParametersModel {
  SectionParamsModel? section1;
  SectionParamsModel? section2;
  SectionParamsModel? section3;
  SectionParamsModel? section4;
  SectionParamsModel? section5;

  SectionParametersModel({
    this.section1,
    this.section2,
    this.section3,
    this.section4,
    this.section5,
  });

  SectionParametersModel.fromJson(Map<String, dynamic> json) {
    section1 = SectionParamsModel.fromJson(json['section1']);
    section2 = SectionParamsModel.fromJson(json['section2']);
    section3 = SectionParamsModel.fromJson(json['section3']);
    section4 = SectionParamsModel.fromJson(json['section4']);
    section5 = SectionParamsModel.fromJson(json['section5']);
  }
}

class SectionParamsModel {
  String? sectionVideoUrl;
  String? sectionQuestion;

  SectionParamsModel({
    this.sectionVideoUrl,
    this.sectionQuestion,
  });

  SectionParamsModel.fromJson(Map<String, dynamic> json) {
    sectionVideoUrl =
        FormatStringUtils.parseVimeoUrlToID(json['sectionVideoUrl'] ?? "");
    sectionQuestion = json['sectionQuestion'] ?? "";
  }
}
