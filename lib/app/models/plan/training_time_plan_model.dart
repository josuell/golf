import 'dart:convert';

class TrainingTimePlanModel {
  final int id;
  final String duration;

  TrainingTimePlanModel({
    required this.id,
    required this.duration,
  });

  factory TrainingTimePlanModel.fromJson(Map<String, dynamic> json) {
    return TrainingTimePlanModel(
      id: int.parse(json['id']),
      duration: json['duration'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id.toString(),
      'duration': duration.toString(),
    };
  }

  String toJsonString() {
    return json.encode(toJson());
  }
}
