class PriceModel {
  final int? id;
  final String? uuid;
  final int? interval;
  final bool? isMonth;
  final double price;
  final String? promoCode;
  final int? promoReductionRate;
  final String? promoExpireAt;
  final String? stripePriceId;

  PriceModel({
    this.id,
    this.uuid,
    this.interval,
    this.isMonth,
    required this.price,
    this.promoCode,
    this.promoReductionRate,
    this.promoExpireAt,
    this.stripePriceId,
  });

  factory PriceModel.fromJson(Map<String, dynamic> json) {
    return PriceModel(
      id: json["id"] ?? 0,
      uuid: json["uuid"] ?? "",
      interval: json["stepInterval"] ?? "",
      isMonth: json["isMonth"] ?? "",
      price: double.tryParse(json["price"].toString())!,
      promoCode: json["promoCode"] ?? "",
      promoReductionRate: json["promoReductionRate"] ?? 1,
      promoExpireAt: json["promoExpireAt"] ?? "",
      stripePriceId: json["stripePriceId"] ?? "",
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PriceModel &&
        other.id == id &&
        other.uuid == uuid &&
        other.interval == interval &&
        other.isMonth == isMonth &&
        other.price == price &&
        other.promoCode == promoCode &&
        other.promoReductionRate == promoReductionRate &&
        other.promoExpireAt == promoExpireAt &&
        other.stripePriceId == stripePriceId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        uuid.hashCode ^
        interval.hashCode ^
        isMonth.hashCode ^
        price.hashCode ^
        promoCode.hashCode ^
        promoReductionRate.hashCode ^
        promoExpireAt.hashCode ^
        stripePriceId.hashCode;
  }
}
