import 'package:flutter/cupertino.dart';

import '../../../utils/common.dart';

class SubscriptionModel {
  final String name;
  final bool fixedPrice;
  final double? crossedOutPrice;
  final double? price;
  final String? promotionalOffer;
  final String? promotionalOfferDescription;
  final List<SubscriptionOfferModel>? offers;
  final List<OfferDescriptionModel> plans;

  SubscriptionModel({
    required this.name,
    required this.fixedPrice,
    this.crossedOutPrice,
    this.price,
    this.promotionalOffer,
    this.promotionalOfferDescription,
    this.offers,
    required this.plans,
  });

  static List<SubscriptionModel> getSubscriptionDetails(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return [
      SubscriptionModel(
          name: "Silver",
          fixedPrice: true,
          crossedOutPrice: 39.90,
          price: 29.90,
          promotionalOffer: "offre valable pour les 1000 personnes inscrits avant le 31 juin 2024",
          promotionalOfferDescription: "ou paiement en une fois de 310,80\$/mois",
          offers: [
            SubscriptionOfferModel(
              title: "Paiement annuel",
              description: "310,80 en une fois",
              price: 310.80,
            ),
            SubscriptionOfferModel(
              title: "Paiement mensuel",
              description: "29.90 par mois pendant 1 an",
              price: 29.90,
            ),
          ],
          plans: [
            OfferDescriptionModel(list: [
              OfferPlanModel(title: word.practice, include: true, descriptions: [word.subscriptionPracticeValue]),
              OfferPlanModel(title: word.course, include: true, descriptions: [word.subscriptionSilverCourseValue]),
              OfferPlanModel(title: word.physical, include: true, descriptions: [word.subscriptionPhysicValue]),
            ]),
            OfferDescriptionModel(list: [
              OfferPlanModel(title: word.profil, include: true, descriptions: [word.subscriptionProfileValue])
            ]),
            OfferDescriptionModel(list: [
              OfferPlanModel(
                  title: word.training,
                  include: true,
                  descriptions: [word.subscriptionSilverTrainingValue1, word.subscriptionSilverTrainingValue2, word.subscriptionSilverTrainingValue3, word.subscriptionSilverTrainingValue4])
            ]),
            OfferDescriptionModel(list: [OfferPlanModel(title: word.subscriptionSilverVideoAnalysis, include: true, descriptions: [])]),
            OfferDescriptionModel(list: [
              OfferPlanModel(title: word.subscriptionVideoCoaching, include: false, descriptions: [word.subscriptionSilverVideoCoachingValue]),
              OfferPlanModel(title: word.subscriptionCoachingStages, include: false, descriptions: [word.subscriptionSilverCoachingStagesValue])
            ])
          ]),
      SubscriptionModel(name: "Premium", fixedPrice: false, offers: [
        SubscriptionOfferModel(price: 489, title: "489\$ pour 3 mois", description: "Renouvelabe tous les ans"),
        SubscriptionOfferModel(price: 949, title: "949\$ pour 6 mois", description: "Renouvelabe tous les ans"),
        SubscriptionOfferModel(price: 1799, title: "1799\$ pour 1 an", description: "Renouvelabe tous les ans"),
      ], plans: [
        OfferDescriptionModel(list: [
          OfferPlanModel(title: word.practice, include: true, descriptions: [word.subscriptionPracticeValue]),
          OfferPlanModel(title: word.subscriptionBioMechanics, include: true, descriptions: [word.subscriptionBioMechanicsValue]),
          OfferPlanModel(title: word.physical, include: true, descriptions: [word.subscriptionPhysicValue]),
        ]),
        OfferDescriptionModel(list: [
          OfferPlanModel(title: word.course, include: true, descriptions: [word.subscriptionPremiumCourseValue])
        ]),
        OfferDescriptionModel(list: [
          OfferPlanModel(
              title: word.subscriptionPremiumTraining,
              include: true,
              descriptions: [word.subscriptionPremiumTrainingValue1, word.subscriptionPremiumTrainingValue2, word.subscriptionPremiumTrainingValue3, word.subscriptionPremiumTrainingValue4])
        ]),
        OfferDescriptionModel(list: [OfferPlanModel(title: word.subscriptionPremiumVideoAnalysis, include: true, descriptions: [])]),
        OfferDescriptionModel(list: [OfferPlanModel(title: word.subscriptionPremiumProfile, include: true, descriptions: [])]),
        OfferDescriptionModel(list: [
          OfferPlanModel(title: word.subscriptionVideoCoaching, include: true, descriptions: [word.subscriptionPremiumVideoCoachingValue]),
          OfferPlanModel(title: word.subscriptionCoachingStages, include: true, descriptions: [word.subscriptionPremiumCoachingStagesValue])
        ])
      ])
    ];
  }
}

class SubscriptionOfferModel {
  final String title;
  final String description;
  final double? price;

  SubscriptionOfferModel({required this.title, required this.description, this.price});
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
