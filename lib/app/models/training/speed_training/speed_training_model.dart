class SpeedTrainingModel {
  final int id;
  final String imageUrl;
  final String title;
  final bool isActive;
  List<SpeedTrainingSubThemeModel>? subThemes;

  SpeedTrainingModel({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.isActive,
  });

  factory SpeedTrainingModel.fromJson(Map<String, dynamic> json) {
    return SpeedTrainingModel(
      id: json["id"] ?? 0,
      imageUrl: json["imageUrl"] ?? "",
      title: json["title"] ?? "",
      isActive: json["isActive"] ?? "",
    );
  }
}

class SpeedTrainingSubThemeModel {
  final int id;
  final String title;
  final String imageUrl;
  List<IssueModel>? issues;

  SpeedTrainingSubThemeModel({
    required this.id,
    required this.title,
    required this.imageUrl,
  });

  factory SpeedTrainingSubThemeModel.fromJson(Map<String, dynamic> json) {
    return SpeedTrainingSubThemeModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
    );
  }
}

class IssueModel {
  final int id;
  final String title;
  final String imageUrl;
  IssueDetailsModel? details;

  IssueModel({
    required this.id,
    required this.title,
    required this.imageUrl,
  });

  factory IssueModel.fromJson(Map<String, dynamic> json) {
    return IssueModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
    );
  }
}

class IssueDetailsModel {
  final String subTitle;
  final List<IssueSolution> solutions;
  final String videoUrl;
  final String thumbnail;

  IssueDetailsModel({
    required this.subTitle,
    required this.solutions,
    required this.videoUrl,
    required this.thumbnail,
  });

  factory IssueDetailsModel.fromJson(Map<String, dynamic> json) {
    return IssueDetailsModel(
        subTitle: json["subTitle"] ?? "",
        videoUrl: json["videoUrl"],
        thumbnail: json["thumbnail"],
        solutions: (json["solutions"] as List)
            .map((e) => IssueSolution.fromJson(e))
            .toList());
  }
}

class IssueSolution {
  final int id;
  final String title;
  final List<String> description;
  final String videoUrl;
  final String thumbnail;

  IssueSolution({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.thumbnail,
  });

  factory IssueSolution.fromJson(Map<String, dynamic> json) {
    return IssueSolution(
      id: json["id"] ?? 0,
      title: json["title"],
      description: List<String>.from(json["description"] as List),
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
    );
  }
}
