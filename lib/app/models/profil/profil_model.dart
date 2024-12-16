import 'package:country_code_picker/country_code_picker.dart';
import 'package:inside_golf_mobile/utils/date_time_utils.dart';
import 'package:intl/intl.dart';

class ProfilModel {
  final String email;
  final String firstname;
  final String lastname;
  final String uuid;
  final String? phone;
  String imageUrl;
  final int? age;
  final DateTime? birthDate;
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
      birthDate: DateTimeUtils.parseStringToDateTime(json["date"]),
      country: json["countryCode"] ?? "",
      city: json["city"] ?? "",
      subscription: json["subscription"] ?? "",
      createdAt: json["createdAt"],
      userParameters: json["userParameters"] ?? {"hcp": 1},
    );
  }

  ProfilModel({
    this.email = "",
    this.firstname = "",
    this.lastname = "",
    this.uuid = "",
    this.phone = "",
    this.imageUrl = "",
    this.birthDate,
    this.age = 0,
    this.country = "",
    this.city = "",
    this.subscription = "",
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
