class StatsValueModel {
  final String reference;
  final double? value;
  final String? index;

  StatsValueModel({
    required this.reference,
    this.value,
    this.index = "hcp",
  });

  factory StatsValueModel.fromJson(Map<String, dynamic> json) {
    return StatsValueModel(
      reference: json["case"],
      value: json["hcp"] != null ? double.tryParse(json["hcp"].toString()) : null,
      index: json["index"] ?? "hcp",
    );
  }
}
