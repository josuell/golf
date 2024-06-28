class MorphoTypeMetaDataModel {
  late final String title;
  late final String value;
  late final MorphotypeMetaDataType type;

  MorphoTypeMetaDataModel({
    required this.title,
    required this.value,
    required this.type,
  });

  MorphoTypeMetaDataModel.fromJson(Map<String, dynamic> json) {
    title = json["title"];
    value = json["value"];
    type = _metaDataType(json["type"]);
  }

  MorphotypeMetaDataType _metaDataType(String type) {
    late MorphotypeMetaDataType morphotypeMetaDataType;
    switch (type) {
      case "champs_libre":
        morphotypeMetaDataType = MorphotypeMetaDataType.text;
        break;
      case "etoile":
        morphotypeMetaDataType = MorphotypeMetaDataType.star;
        break;
    }
    return morphotypeMetaDataType;
  }
}

enum MorphotypeMetaDataType { text, star }
