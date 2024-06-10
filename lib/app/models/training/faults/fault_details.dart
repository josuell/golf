class FaultDetailsModel {
  final int id;
  final String uuid;
  final String title;
  final String subTitle;
  final String description;
  final String videoUrl;
  final String thumbnail;
  final List<Solution> solutions;

  FaultDetailsModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.videoUrl,
    required this.thumbnail,
    required this.solutions,
  });

  factory FaultDetailsModel.fromJson(Map<String, dynamic> json) {
    var solutionsList = json['solutions'] ;
    List<Solution> solutions =
        solutionsList.map((i) => Solution.fromJson(i)).toList();

    return FaultDetailsModel(
      id: json['@id'] ?? "",
      uuid: json['uuid'] ?? "",
      title: json['title'] ?? "",
      subTitle: json['subTitle'] ?? "",
      description: json['description'] ?? "",
      videoUrl: json['videoUrl'] ?? "",
      thumbnail: json['thumbnail'] ?? "",
      solutions: List<Solution>.from(json['solutions']) ?? [],
    );
  }
}

class Solution {
  final String id;
  final String uuid;
  final String title;
  final String thumbnail;
  final List<String> description;

  Solution({
    required this.id,
    required this.uuid,
    required this.title,
    required this.description,
    required this.thumbnail,
  });

  factory Solution.fromJson(Map<String, dynamic> json) {
    return Solution(
      id: json['@id'] ?? "",
      uuid: json['uuid'] ?? "",
      title: json['title'] ?? "",
      description: List<String>.from(json['description'] ?? []),
      thumbnail: json['thumbnail'] ?? "",
    );
  }
}



