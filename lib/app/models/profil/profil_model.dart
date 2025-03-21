import 'package:inside_golf_mobile/app/models/helper/date_time_zone_model.dart';

class ProfilModel {
  late String email;
  late String? firstname;
  late String? lastname;
  late String uuid;
  late String? phone;
  String? imageUrl;
  late int? age;
  late String? birthDate;
  late String? countryCode;
  late String? country;
  late String? city;
  late String? subscription;
  late DateTimeZoneModel? createdAt;
  late int? trainingCount;
  late int? trainingElapsedTime;
  late UserParametersModel? userParameters;
  bool? isSubscribed = false;

  factory ProfilModel.fromJson(Map<String, dynamic> json) {
    return ProfilModel(
      email: json["email"],
      firstname: json["firstname"] ?? "",
      lastname: json["lastname"] ?? "",
      uuid: json["uuid"] ?? "",
      phone: json["phone"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
      age: json["age"] ?? 0,
      birthDate: json["birthdate"] ?? "",
      countryCode: json["countryCode"] ?? "",
      country: json["country"] ?? "",
      city: json["city"] ?? "",
      subscription: json["subscription"] ?? "",
      trainingCount: json["trainingCount"] ?? 0,
      trainingElapsedTime: json["trainingElapsedTime"] ?? 0,
      createdAt: DateTimeZoneModel.fromJson(json["createdAt"]),
      userParameters: json["userParameters"] != null ? UserParametersModel.fromJson(json["userParameters"]) : UserParametersModel(),
      isSubscribed: json["isSubscribed"] ?? false,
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
    this.countryCode = "",
    this.country = "",
    this.city = "",
    this.subscription = "",
    this.createdAt,
    this.trainingCount = 0,
    this.trainingElapsedTime = 0,
    this.userParameters,
    this.isSubscribed = false,
  });
}

class UserParametersModel {
  double? hcp;

  UserParametersModel({
    this.hcp = 1.0,
  });

  factory UserParametersModel.fromJson(Map<String, dynamic> json) {
    return UserParametersModel(
      hcp: _limitHcp(double.tryParse(json["hcp"].toString())!),
    );
  }

  static double _limitHcp(double hcp) {
    if (hcp >= 53.9) {
      return 53.9;
    } else if (hcp <= -7) {
      return -7;
    }
    return hcp;
  }
}
