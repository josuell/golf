class PriceModel {
  final int? id;
  final String? uuid;
  final String? interval;
  final double price;
  final String? promoCode;
  final int? promoReductionRate;
  final String? promoExpireAt;
  final String? stripePriceId;

  PriceModel({
    this.id,
    this.uuid,
    this.interval,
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
      interval: json["interval"] ?? "",
      price: json["price"],
      promoCode: json["promoCode"] ?? "",
      promoReductionRate: json["promoReductionRate"] ?? 1,
      promoExpireAt: json["promoExpireAt"] ?? "",
      stripePriceId: json["stripePriceId"] ?? "",
    );
  }
}
