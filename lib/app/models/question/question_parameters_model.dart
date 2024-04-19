class QuestionParametersModel {
  ParametersModel? section1;
  ParametersModel? section2;
  ParametersModel? section3;
  ParametersModel? section4;
  ParametersModel? section5;

  QuestionParametersModel({
    this.section1,
    this.section2,
    this.section3,
    this.section4,
    this.section5,
  });

  QuestionParametersModel.fromJson(Map<String, dynamic> json) {
    section1 = ParametersModel.fromJson(json['1']);
    section2 = ParametersModel.fromJson(json['2']);
    section3 = ParametersModel.fromJson(json['3']);
    section4 = ParametersModel.fromJson(json['4']);
    section5 = ParametersModel.fromJson(json['5']);
  }
}

class ParametersModel {
  String? sectionVideoUrl;
  String? sectionQuestion;

  ParametersModel({
    this.sectionVideoUrl,
    this.sectionQuestion,
  });

  ParametersModel.fromJson(Map<String, dynamic> json) {
    sectionVideoUrl = json['sectionVideoUrl'];
    sectionQuestion = json['sectionQuestion'];
  }
}
