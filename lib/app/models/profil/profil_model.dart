class ProfilModel {
  final String email;
  final String firstname;
  final String lastname;
  final String uuid;
  final String phone;
  final String imageUrl;

  factory ProfilModel.fromJson(Map<String, Object> json) {
    return ProfilModel(
      email: json["email"] as String,
      firstname: json["firstname"] as String,
      lastname: json["lastname"] as String,
      uuid: json["uuid"] as String,
      phone: json["phone"] as String,
      imageUrl: json["imageUrl"] as String,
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
