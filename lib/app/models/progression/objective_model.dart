class ObjectiveModel {
  int? id;
  String? value;
  String? comment;

  ObjectiveModel({
    this.id = 0,
    this.value = "",
    this.comment = "",
  });

  set setId(int id) {
    this.id = id;
  }

  set setValue(String value) {
    this.value = value;
  }

  set setComment(String comment) {
    this.comment = comment;
  }

  factory ObjectiveModel.fromJson(Map<String, dynamic>? json) {
    if (json != null) {
      return ObjectiveModel(
        id: json["id"] ?? 0,
        value: json["value"] ?? "",
        comment: json["comment"] ?? "",
      );
    }
    return ObjectiveModel(
      id: 0,
      value: "",
      comment: "",
    );
  }
}
