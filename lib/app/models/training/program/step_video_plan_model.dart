class StepVideoModel {
  final int id;
  final String title;
  final int duration;
  final bool isViewed;
  final bool isCompleted;
  final String uuid;

  StepVideoModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.isViewed,
    required this.isCompleted,
    required this.uuid,
  });

  factory StepVideoModel.fromJson(Map<String, dynamic> json) {
    return StepVideoModel(
      id: json["id"],
      title: json["title"],
      duration: json["duration"],
      isViewed: json["isViewed"],
      isCompleted: json["isCompleted"],
      uuid: json["uuid"],
    );
  }
}
