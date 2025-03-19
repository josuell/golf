import 'package:inside_golf_mobile/app/screen/testing/practice/constant/enum.dart';

class StatsValueModel {
  final String reference;
  final String? shortName;
  final SituationType? situationType;
  double? value;
  final String? index;

  StatsValueModel({
    required this.reference,
    this.shortName,
    this.value,
    this.situationType,
    this.index = "hcp",
  });

  set setValue(double? value) {
    this.value = value;
  }

  factory StatsValueModel.fromJson(Map<String, dynamic> json) {
    return StatsValueModel(
      reference: json["case"],
      situationType: json["situation"] != null ? _setSituationType(json["situation"]) : null,
      shortName: json["shortName"],
      value: json["hcp"] != null ? double.tryParse(json["hcp"].toString()) : null,
      index: json["index"] ?? "hcp",
    );
  }

  static SituationType _setSituationType(int index) {
    switch (index) {
      case 1:
        return SituationType.plat;
      case 2:
        return SituationType.pente;
      case 3:
        return SituationType.rough;
      case 4:
        return SituationType.fairway;
      default:
        return SituationType.plat;
    }
  }
}
