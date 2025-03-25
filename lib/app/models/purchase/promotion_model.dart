import 'package:inside_golf_mobile/app/models/helper/date_time_zone_model.dart';

class PromotionModel {
  final String? uuid;
  final String? promoCode;
  final double? promoPercent;
  final double? promoReductionRate;
  final DateTimeZoneModel? promoExpireAt;
  final int? timesRedeemed;
  final int? promoCodeMaxUsage;

  PromotionModel({
    this.uuid,
    this.promoCode,
    this.promoPercent = 0,
    this.promoReductionRate = 0,
    this.promoExpireAt,
    this.promoCodeMaxUsage,
    this.timesRedeemed,
  });

  factory PromotionModel.fromJson(Map<String, dynamic> json) {
    return PromotionModel(
      uuid: json["uuid"] ?? "",
      promoCode: json["code"] ?? "",
      timesRedeemed: json["timesRedeemed"] != null ? int.tryParse(json["timesRedeemed"].toString()) : 0,
      promoPercent: json["promoPrice"] != null ? double.tryParse(json["promoPrice"].toString()) : 0.0,
      promoReductionRate: json["reductionRate"] != null ? double.tryParse(json["reductionRate"].toString()) : 1.0,
      promoExpireAt: DateTimeZoneModel.fromJson(json["expireAt"]),
      promoCodeMaxUsage: json["maxUsage"] != null ? int.tryParse(json["maxUsage"].toString()) : null,
    );
  }
}
