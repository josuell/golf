class ProfilModel {
  final String email;
  final String firstname;
  final String lastname;
  final String uuid;
  final String? phone;
  final String? imageUrl;

  factory ProfilModel.fromJson(Map<String, dynamic> json) {
    return ProfilModel(
      email: json["email"],
      firstname: json["firstname"],
      lastname: json["lastname"],
      uuid: json["uuid"],
      phone: json["phone"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
    );
  }

  ProfilModel(
      {required this.email,
      required this.firstname,
      required this.lastname,
      required this.uuid,
      required this.phone,
      required this.imageUrl});
}
