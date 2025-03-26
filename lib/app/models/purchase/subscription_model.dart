import 'package:inside_golf_mobile/app/models/helper/date_time_zone_model.dart';
import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/models/purchase/promotion_model.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class SubscriptionModel {
  String? uuid;
  String? name;
  double? price;
  String? priceUuid;
  String? stripeProductId;
  String? stripePriceId;
  double? reducedPrice;
  String? reducedPriceUuid;
  String? reducedPriceStripePriceId;
  int? reducedPriceMaxUsage;
  int? reducedPriceTimesRedeemed;
  String? customerID;
  List<CoachModel>? coachList = [];
  DateTimeZoneModel? reducedPriceExpiryDate;
  List<PromotionModel>? promotionOffer = [];
  List<OfferDescriptionModel>? plans = [];

  SubscriptionModel({
    this.uuid = "",
    this.name = "",
    this.reducedPrice = 0,
    this.price = 0,
    this.priceUuid = "",
    this.stripeProductId = "",
    this.stripePriceId = "",
    this.reducedPriceUuid = "",
    this.reducedPriceStripePriceId = "",
    this.reducedPriceMaxUsage = 0,
    this.reducedPriceTimesRedeemed,
    this.reducedPriceExpiryDate,
    this.promotionOffer,
    this.customerID,
    this.plans,
    this.coachList,
  });

  set setPlans(List<OfferDescriptionModel> plans) {
    this.plans = plans;
  }

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      uuid: json["uuid"] ?? "",
      name: json["title"] ?? "",
      customerID: json["customerID"] ?? "",
      price: json["price"] != null ? double.parse(json["price"].toString()) : 0.0,
      reducedPrice: json["reducedPrice"] != null ? double.parse(json["reducedPrice"].toString()) : 0.0,
      priceUuid: json["priceUuid"] ?? "",
      stripeProductId: json["stripeProductId"] ?? "",
      stripePriceId: json["stripePriceId"] ?? "",
      reducedPriceUuid: json["reducedPriceUuid"] ?? "",
      reducedPriceStripePriceId: json["reducedPriceStripePriceId"] ?? "",
      reducedPriceMaxUsage: json["reducedPriceMaxUsage"] != null ? int.parse(json["reducedPriceMaxUsage"].toString()) : null,
      reducedPriceTimesRedeemed: json["reducedPriceTimesRedeemed"] != null ? int.parse(json["reducedPriceTimesRedeemed"].toString()) : null,
      reducedPriceExpiryDate: json["reducedPriceExpireAt"] != null ? DateTimeZoneModel.fromJson(json["reducedPriceExpireAt"]) : null,
      promotionOffer: (json["promotionCodes"] as List).map((value) => PromotionModel.fromJson(value)).toList(),
      coachList: (json["coaches"] as List).map((value) => CoachModel.fromJson(value)).toList(),
    );
  }

  static List<OfferDescriptionModel> getPlans(context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return [
      OfferDescriptionModel(list: [
        OfferPlanModel(title: word.practice, include: true, descriptions: [word.subscriptionPracticeValue]),
        OfferPlanModel(title: word.course, include: true, descriptions: [word.subscriptionSilverCourseValue]),
        OfferPlanModel(title: word.physical, include: true, descriptions: [word.subscriptionPhysicValue]),
      ]),
      OfferDescriptionModel(list: [
        OfferPlanModel(title: word.profil, include: true, descriptions: [word.subscriptionProfileValue])
      ]),
      OfferDescriptionModel(list: [
        OfferPlanModel(title: word.training, include: true, descriptions: [
          word.subscriptionSilverTrainingValue1,
          word.subscriptionSilverTrainingValue2,
          word.subscriptionSilverTrainingValue3,
          word.subscriptionSilverTrainingValue4
        ])
      ]),
      OfferDescriptionModel(list: [OfferPlanModel(title: word.subscriptionSilverVideoAnalysis, include: true, descriptions: [])]),
    ];
  }
}

class OfferDescriptionModel {
  final List<OfferPlanModel> list;

  OfferDescriptionModel({required this.list});
}

class OfferPlanModel {
  final String title;
  final bool include;
  final List<String> descriptions;

  OfferPlanModel({required this.title, required this.include, required this.descriptions});
}
