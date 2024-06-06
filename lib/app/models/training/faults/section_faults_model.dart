import 'package:inside_golf_mobile/app/models/training/faults/fault_model.dart';

class SectionFaultModel {
  final String title;
  final List<FaultModel> faults;

  SectionFaultModel({
    required this.title,
    required this.faults,
  });

  factory SectionFaultModel.fromJson(Map<String, dynamic> json) {
    return SectionFaultModel(
      title: json["title"],
      faults:
          (json["faults"] as List).map((e) => FaultModel.fromJson(e)).toList(),
    );
  }
}
