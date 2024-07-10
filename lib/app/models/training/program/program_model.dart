import 'package:inside_golf_mobile/app/models/training/program/sub_program_model.dart';

class ProgramModel {
  final int id;
  final String name;
  final String imageUrl;
  final String uuid;
  final List<String> specifications;
  List<SubProgramModel>? subPrograms;

  ProgramModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.specifications,
    required this.uuid,
  });

  factory ProgramModel.fromJson(Map<String, dynamic> json) {
    return ProgramModel(
      id: json["id"],
      name: json["name"],
      imageUrl: json["imageUrl"],
      specifications: List<String>.from(
        json["specifications"] as List,
      ),
      uuid: json["uuid"],
    );
  }
}
