class CurrentHCPModel {
  double? practice;
  double? course;

  CurrentHCPModel({
    this.practice,
    this.course,
  });

  factory CurrentHCPModel.fromJson(Map<String, dynamic> json) {
    return CurrentHCPModel(
      practice: json['practice'] != null ? double.parse(json['practice'].toString()) : null,
      course: json['course'] != null ? double.parse(json['course'].toString()) : null,
    );
  }
}
