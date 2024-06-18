class MorphoTypeMetaDataModel {
  final String text;
  final dynamic value;
  final MorphotypeMetaDataType type;

  MorphoTypeMetaDataModel({
    required this.text,
    required this.value,
    required this.type,
  });

  factory MorphoTypeMetaDataModel.fromJson(Map<String, dynamic> json) {
    return MorphoTypeMetaDataModel(
      text: json["text"],
      value: json["value"],
      type: json["type"] == "text"
          ? MorphotypeMetaDataType.text
          : MorphotypeMetaDataType.star,
    );
  }
}

enum MorphotypeMetaDataType { text, star }
