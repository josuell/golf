import 'package:inside_golf_mobile/utils/date_time_utils.dart';

class PriceModel {
  final String? uuid;
  final int? interval;
  final bool? isMonth;
  final double price;
  final String? promoCode;
  final double? promoPercent;
  final int? promoReductionRate;
  final DateTime? promoExpireAt;
  final String? stripePriceId;
  final int? timesRedeemed;
  final int? promoCodeMaxUsage;

  PriceModel({
    this.uuid,
    this.interval,
    this.isMonth,
    required this.price,
    this.promoCode,
    this.promoPercent,
    this.promoReductionRate,
    this.promoExpireAt,
    this.stripePriceId,
    this.timesRedeemed = 0,
    this.promoCodeMaxUsage = 0,
  });

  factory PriceModel.fromJson(Map<String, dynamic> json) {
    return PriceModel(
      uuid: json["uuid"] ?? "",
      interval: json["stepInterval"] ?? 0,
      isMonth: json["isMonth"] ?? false,
      price: double.tryParse(json["price"].toString())!,
      promoCode: json["promoCode"] ?? "",
      promoPercent: double.tryParse(json["promoPrice"].toString()) ?? 0.0,
      promoReductionRate: json["promoReductionRate"] ?? 1,
      promoExpireAt: json["promoExpireAt"] != null ? DateTimeUtils.parseStringToDateTime(json["promoExpireAt"]) : DateTime.now(),
      stripePriceId: json["stripePriceId"] ?? "",
      timesRedeemed: json["timesRedeemed"] ?? 0,
      promoCodeMaxUsage: json["promoCodeMaxUsage"] ?? 0,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PriceModel &&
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
    return uuid.hashCode ^
        interval.hashCode ^
        isMonth.hashCode ^
        price.hashCode ^
        promoCode.hashCode ^
        promoReductionRate.hashCode ^
        promoExpireAt.hashCode ^
        stripePriceId.hashCode;
  }
}
