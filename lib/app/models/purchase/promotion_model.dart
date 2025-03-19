import 'package:inside_golf_mobile/app/models/helper/date_time_zone_model.dart';

class PromotionModel {
  final String? uuid;
  final String? promoCode;
  final double? promoPercent;
  final double? promoReductionRate;
  final DateTimeZoneModel? promoExpireAt;
  final int? promoCodeMaxUsage;

  PromotionModel({
    this.uuid,
    this.promoCode,
    this.promoPercent,
    this.promoReductionRate,
    this.promoExpireAt,
    this.promoCodeMaxUsage,
  });

  factory PromotionModel.fromJson(Map<String, dynamic> json) {
    return PromotionModel(
      uuid: json["uuid"] ?? "",
      promoCode: json["code"] ?? "",
      promoPercent: json["promoPrice"] != null ? double.tryParse(json["promoPrice"].toString()) : 0.0,
      promoReductionRate: json["reductionRate"] != null ? double.tryParse(json["reductionRate"].toString()) : 0,
      promoExpireAt: DateTimeZoneModel.fromJson(json["expireAt"]),
      promoCodeMaxUsage: json["maxUsage"] != null ? int.tryParse(json["maxUsage"].toString()) : null,
    );
  }
}
