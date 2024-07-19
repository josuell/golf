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

  static List<SubscriptionModel> defaultSubscriptions = [
    SubscriptionModel(
        name: "Silver",
        fixedPrice: true,
        crossedOutPrice: 39.90,
        price: 29.90,
        promotionalOffer:
            "offre valable pour les 1000 personnes inscrits avant le 31 juin 2024",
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
            OfferPlanModel(
                title: "Practice",
                include: true,
                descriptions: ["Testing et simulation index"]),
            OfferPlanModel(
                title: "Bio-mécanique",
                include: true,
                descriptions: ["Votre swing naturel"]),
            OfferPlanModel(
                title: "Physique",
                include: true,
                descriptions: ["Testing et simulation index"]),
          ]),
          OfferDescriptionModel(list: [
            OfferPlanModel(
                title: "Profil",
                include: true,
                descriptions: ["Carnet, suivi & progression"])
          ]),
          OfferDescriptionModel(list: [
            OfferPlanModel(title: "Training", include: true, descriptions: [
              "test 1",
              "description mais longue",
              "+ 10 formations chaque trimestre"
            ])
          ]),
          OfferDescriptionModel(list: [
            OfferPlanModel(
                title: "Analyseur vidéo pour corriger, progresser rapidement",
                include: true,
                descriptions: [])
          ]),
          OfferDescriptionModel(list: [
            OfferPlanModel(
                title: "Coaching en visio",
                include: false,
                descriptions: ["visio"]),
            OfferPlanModel(
                title: "Coaching stages",
                include: false,
                descriptions: ["stages de golf"])
          ])
        ]),
    SubscriptionModel(name: "Premium", fixedPrice: false, offers: [
      SubscriptionOfferModel(
          price: 489,
          title: "489\$ pour 3 mois",
          description: "Renouvelabe tous les ans"),
      SubscriptionOfferModel(
          price: 949,
          title: "949\$ pour 6 mois",
          description: "Renouvelabe tous les ans"),
      SubscriptionOfferModel(
          price: 1799,
          title: "1799\$ pour 1 an",
          description: "Renouvelabe tous les ans"),
    ], plans: [
      OfferDescriptionModel(list: [
        OfferPlanModel(
            title: "Practice",
            include: true,
            descriptions: ["Testing et simulation index"]),
        OfferPlanModel(
            title: "Bio-mécanique",
            include: true,
            descriptions: ["Votre swing naturel"]),
        OfferPlanModel(
            title: "Physique",
            include: true,
            descriptions: ["Testing et simulation index"]),
      ]),
      OfferDescriptionModel(list: [
        OfferPlanModel(
            title: "Profil",
            include: true,
            descriptions: ["Carnet, suivi & progression"])
      ]),
      OfferDescriptionModel(list: [
        OfferPlanModel(title: "Training", include: true, descriptions: [
          "test 1",
          "description mais longue",
          "+ 10 formations chaque trimestre"
        ])
      ]),
      OfferDescriptionModel(list: [
        OfferPlanModel(
            title: "Analyseur vidéo pour corriger, progresser rapidement",
            include: true,
            descriptions: [])
      ]),
      OfferDescriptionModel(list: [
        OfferPlanModel(
            title: "Coaching en visio",
            include: true,
            descriptions: ["visio", "test coach", "test coach 2"]),
        OfferPlanModel(title: "Coaching stages", include: true, descriptions: [
          "stages de golf",
          "votre stage est valable pendant 1 an"
        ])
      ])
    ])
  ];
}

class SubscriptionOfferModel {
  final String title;
  final String description;
  final double? price;

  SubscriptionOfferModel(
      {required this.title, required this.description, this.price});
}

class OfferDescriptionModel {
  final List<OfferPlanModel> list;

  OfferDescriptionModel({required this.list});
}

class OfferPlanModel {
  final String title;
  final bool include;
  final List<String> descriptions;

  OfferPlanModel(
      {required this.title, required this.include, required this.descriptions});
}
