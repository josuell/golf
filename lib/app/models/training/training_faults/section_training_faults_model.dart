import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';

class SectionTrainingFaultModel {
  final String title;
  final List<TrainingFaultModel> faults;

  SectionTrainingFaultModel({
    required this.title,
    required this.faults,
  });

  factory SectionTrainingFaultModel.fromJson(Map<String, dynamic> json) {
    return SectionTrainingFaultModel(
      title: json["title"],
      faults: (json["faults"] as List)
          .map((e) => TrainingFaultModel.fromJson(e))
          .toList(),
    );
  }
}
