class ProfilModel {
  final String email;
  final String firstname;
  final String lastname;
  final String uuid;
  final String? phone;
  final String imageUrl;
  final int? age;
  final String? country;
  final String? city;
  final String? subscription;

  factory ProfilModel.fromJson(Map<String, dynamic> json) {
    return ProfilModel(
        email: json["email"],
        firstname: json["firstname"],
        lastname: json["lastname"],
        uuid: json["uuid"],
        phone: json["phone"] ?? "",
        imageUrl: json["imageUrl"] ?? "",
        age: json["age"] ?? 0,
        country: json["country"] ?? "",
        city: json["city"] ?? "",
        subscription: json["subscription"] ?? "");
  }

  ProfilModel(
      {required this.email,
      required this.firstname,
      required this.lastname,
      required this.uuid,
      required this.phone,
      required this.imageUrl,
      required this.age,
      required this.country,
      required this.city,
      required this.subscription});
}
