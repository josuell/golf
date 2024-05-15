import 'package:country_code_picker/country_code_picker.dart';
import 'package:intl/intl.dart';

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
  final String? createdAt;
  final Map<String, dynamic> userParameters;

  factory ProfilModel.fromJson(Map<String, dynamic> json) {
    return ProfilModel(
        email: json["email"],
        firstname: json["firstname"],
        lastname: json["lastname"],
        uuid: json["uuid"],
        phone: json["phone"] ?? "",
        imageUrl: json["imageUrl"] ?? "",
        age: json["age"] ?? 0,
        country: json["countryCode"] ?? "",
        city: json["city"] ?? "",
        subscription: json["subscription"] ?? "",
        createdAt: json["createdAt"],
        userParameters: json["userParameters"] ?? {"hcp": 1});
  }

  ProfilModel({
    required this.email,
    required this.firstname,
    required this.lastname,
    required this.uuid,
    required this.phone,
    required this.imageUrl,
    required this.age,
    required this.country,
    required this.city,
    required this.subscription,
    this.createdAt,
    required this.userParameters,
  });

  formattedDate() {
    if (createdAt == null) {
      return "";
    }
    DateTime date = DateTime.parse(createdAt!);
    var outputFormat = DateFormat("dd/MM/yyyy");
    var outputDate = outputFormat.format(date);

    return outputDate;
  }

  getCountryName() {
    try {
      var country = CountryCode.fromCountryCode(this.country ?? "");
      return country.name ?? "Inconnue";
    } catch (error) {
      return "Inconnue";
    }
  }
}
