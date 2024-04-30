class ProfilModel {
  final String name;

  ProfilModel({required this.name});

  factory ProfilModel.fromJson(Map<String, Object> json) {
    return ProfilModel(name: json["name"] as String);
  }
}
