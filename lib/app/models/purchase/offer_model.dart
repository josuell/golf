import 'package:inside_golf_mobile/app/models/purchase/price_model.dart';

class OfferModel {
  final int? id;
  final String? uuid;
  final String title;
  final String description;
  final String? stripeProductId;
  final String? expireAt;
  final String? customerID;
  final List<PriceModel>? prices;

  OfferModel({
    this.id,
    required this.title,
    this.uuid,
    required this.description,
    this.stripeProductId,
    this.expireAt,
    this.prices,
    this.customerID,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json["id"] ?? 0,
      title: json["title"],
      uuid: json["uuid"] ?? "",
      description: json["description"],
      stripeProductId: json["stripeProductId"] ?? "",
      expireAt: json["expireAt"] ?? "",
      customerID: json["customerId"] ?? "",
      prices:
          (json["prices"] as List).map((e) => PriceModel.fromJson(e)).toList(),
    );
  }
}
