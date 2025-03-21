import 'package:inside_golf_mobile/app/models/helper/date_time_zone_model.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';

class CoachModel {
  final String? imageUrl;
  final String? fullname;
  final String? email;
  final String? firstname;
  final String? lastname;
  final String? uuid;
  final String? phone;
  final int? age;
  final String? subscription;
  final DateTimeZoneModel? createdAt;
  final Map<String, dynamic>? userParameters;
  List<VideoModel>? videos = [];

  CoachModel({
    this.imageUrl,
    this.fullname,
    this.email,
    this.firstname,
    this.lastname,
    this.uuid,
    this.phone,
    this.age,
    this.subscription,
    this.createdAt,
    this.userParameters,
    this.videos,
  });

  factory CoachModel.fromJson(Map<String, dynamic> json) {
    return CoachModel(
      fullname: json["fullname"] ?? "",
      email: json["email"] ?? "",
      firstname: json["firstname"] ?? "",
      lastname: json["lastname"] ?? "",
      uuid: json["uuid"] ?? "",
      phone: json["phone"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
      age: json["age"] ?? 0,
      subscription: json["subscription"] ?? "",
      createdAt: DateTimeZoneModel.fromJson(json["createdAt"]),
      userParameters: json["userParameters"] ?? {"hcp": 1},
      videos: json["coachVideo"] != null ? (json["coachVideo"] as List).map((json) => VideoModel.fromJson(json)).toList() : [],
    );
  }
}
