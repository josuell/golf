import 'package:decimal/decimal.dart';

class Subscription {
  final String name;
  final bool fixedPrice;
  final Decimal? crossedOutPrice;
  final Decimal? price;
  final String? promotionalOffer;
  final String? promotionalOfferDescription;
  final List<SubscriptionOffer>? offers;
  final List<PlanIncludedList> plans;

  Subscription({
    required this.name,
    required this.fixedPrice,
    this.crossedOutPrice,
    this.price,
    this.promotionalOffer,
    this.promotionalOfferDescription,
    this.offers,
    required this.plans,
  });

  static List<Subscription> defaultSubscriptions = [
    Subscription(
        name: "Sliver",
        fixedPrice: true,
        crossedOutPrice: Decimal.parse("39.90"),
        price: Decimal.parse("29.90"),
        promotionalOffer:
            "offre valable pour les 1000 personnes inscrits avant le 31 juin 2024",
        promotionalOfferDescription: "ou paiement en une fois de 310,80\$/mois",
        plans: [
          PlanIncludedList(list: [
            OfferPlan(
                title: "Practice",
                include: true,
                descriptions: ["Testing et simulation index"]),
            OfferPlan(
                title: "Bio-mécanique",
                include: true,
                descriptions: ["Votre swing naturel"]),
            OfferPlan(
                title: "Physique",
                include: true,
                descriptions: ["Testing et simulation index"]),
          ]),
          PlanIncludedList(list: [
            OfferPlan(
                title: "Profil",
                include: true,
                descriptions: ["Carnet, suivi & progression"])
          ]),
          PlanIncludedList(list: [
            OfferPlan(title: "Training", include: true, descriptions: [
              "test 1",
              "description mais longue",
              "+ 10 formations chaque trimestre"
            ])
          ]),
          PlanIncludedList(list: [
            OfferPlan(
                title: "Analyseur vidéo pour corriger, progresser rapidement",
                include: true,
                descriptions: [])
          ]),
          PlanIncludedList(list: [
            OfferPlan(
                title: "Coaching en visio",
                include: false,
                descriptions: ["visio"]),
            OfferPlan(
                title: "Coaching stages",
                include: false,
                descriptions: ["stages de golf"])
          ])
        ]),
    Subscription(name: "Premium", fixedPrice: false, offers: [
      SubscriptionOffer(
          price: Decimal.parse("489"),
          title: "489\$ pour 3 mois",
          description: "Renouvelabe tous les ans"),
      SubscriptionOffer(
          price: Decimal.parse("949"),
          title: "949\$ pour 6 mois",
          description: "Renouvelabe tous les ans"),
      SubscriptionOffer(
          price: Decimal.parse("1799"),
          title: "1799\$ pour 1 an",
          description: "Renouvelabe tous les ans"),
    ], plans: [
      PlanIncludedList(list: [
        OfferPlan(
            title: "Practice",
            include: true,
            descriptions: ["Testing et simulation index"]),
        OfferPlan(
            title: "Bio-mécanique",
            include: true,
            descriptions: ["Votre swing naturel"]),
        OfferPlan(
            title: "Physique",
            include: true,
            descriptions: ["Testing et simulation index"]),
      ]),
      PlanIncludedList(list: [
        OfferPlan(
            title: "Profil",
            include: true,
            descriptions: ["Carnet, suivi & progression"])
      ]),
      PlanIncludedList(list: [
        OfferPlan(title: "Training", include: true, descriptions: [
          "test 1",
          "description mais longue",
          "+ 10 formations chaque trimestre"
        ])
      ]),
      PlanIncludedList(list: [
        OfferPlan(
            title: "Analyseur vidéo pour corriger, progresser rapidement",
            include: true,
            descriptions: [])
      ]),
      PlanIncludedList(list: [
        OfferPlan(
            title: "Coaching en visio",
            include: true,
            descriptions: ["visio", "test coach", "test coach 2"]),
        OfferPlan(title: "Coaching stages", include: true, descriptions: [
          "stages de golf",
          "votre stage est valable pendant 1 an"
        ])
      ])
    ])
  ];
}

class SubscriptionOffer {
  final String title;
  final String description;
  final Decimal? price;

  SubscriptionOffer(
      {required this.title, required this.description, this.price});
}

class PlanIncludedList {
  final List<OfferPlan> list;

  PlanIncludedList({required this.list});
}

class OfferPlan {
  final String title;
  final bool include;
  final List<String> descriptions;

  OfferPlan(
      {required this.title, required this.include, required this.descriptions});
}
