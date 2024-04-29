import 'package:decimal/decimal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/app/models/profil/subscription_model.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_view.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: CustomTabView(items: [
        TabItem(
            text: word.subscriptionSliver,
            widget: subscriptionTab(
                context: context, sub: Subscription.defaultSubscriptions[0])),
        TabItem(
            text: word.subscriptionPremium,
            widget: subscriptionTab(
                context: context, sub: Subscription.defaultSubscriptions[1]))
      ]),
      bottomSheet: SizedBox(
        height: 133,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              CustomTextButton(text: word.chooseOffer, onPressed: () {}),
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.8,
                child: Text(
                  word.chooseOfferDescription,
                  style: textTheme.displaySmall,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.clip,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget subscriptionTab(
      {required BuildContext context, required Subscription sub}) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [subscription(sub), questionsContainer(context: context)],
        ),
      ),
    );
  }

  Widget subscription(Subscription subscription) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme theme = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: ColorsPallete.blue80, borderRadius: BorderRadius.circular(18)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            width: double.maxFinite,
            decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: ColorsPallete.green60, width: 2),
                borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                Text(
                  "${word.subscription} ${subscription.name}".toUpperCase(),
                  style: theme.titleSmall!.copyWith(fontSize: 18),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  child: subscription.fixedPrice
                      ? fixedPrice(subscription, theme)
                      : multipleOffers(subscription, theme),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(subscription.plans.length, (index) {
              return planContainer(subscription.plans[index].list, theme);
            }),
          )
        ],
      ),
    );
  }

  Widget fixedPrice(Subscription subscription, TextTheme theme) {
    return Column(
      children: [
        Text(
          "${subscription.crossedOutPrice}\$/mois",
          style: theme.titleSmall!
              .copyWith(fontSize: 18, decoration: TextDecoration.lineThrough),
        ),
        Text(
          "${subscription.price}\$/mois",
          style: theme.titleSmall!
              .copyWith(fontSize: 18, color: ColorsPallete.red40),
        ),
        Text(
          "soit ${subscription.price! * Decimal.parse("12")} pour 1 ans",
          style: theme.labelSmall,
        ),
        Text(
          "${subscription.promotionalOffer}",
          style: theme.labelMedium!
              .copyWith(color: ColorsPallete.red40, fontSize: 8),
        ),
        Text(
          "${subscription.promotionalOfferDescription}",
          style: theme.labelLarge!.copyWith(fontWeight: FontWeight.bold),
        )
      ],
    );
  }

  Widget multipleOffers(Subscription subscription, TextTheme theme) {
    Decimal? selectedValue;
    return Column(
      children: List.generate(subscription.offers!.length, (index) {
        SubscriptionOffer offer = subscription.offers![index];
        return RadioListTile(
          value: offer.price,
          groupValue: selectedValue,
          onChanged: (value) {},
          title: Column(
            children: [
              Text(
                offer.title,
                style: theme.titleSmall!.copyWith(fontSize: 16),
              ),
              Text(
                offer.description,
                style: theme.labelSmall,
              )
            ],
          ),
        );
      }),
    );
  }

  Widget planContainer(List<OfferPlan> list, TextTheme theme) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(list.length, (index) {
                OfferPlan plan = list[index];
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            plan.include ? Icons.check : Icons.close,
                            color: plan.include
                                ? ColorsPallete.green60
                                : ColorsPallete.red70,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            child: Text(
                              "${plan.title} :",
                              overflow: TextOverflow.clip,
                              style: theme.displayMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: (MediaQuery.of(context).size.width / 2) - 50,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children:
                            List.generate(plan.descriptions.length, (index) {
                          return Text(
                            plan.descriptions[index],
                            textAlign: TextAlign.end,
                            style: theme.labelSmall!.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          );
                        }),
                      ),
                    )
                  ],
                );
              })),
          const SizedBox(
            height: 10,
          ),
          const Divider(
            height: 1,
            color: Colors.white,
          )
        ],
      ),
    );
  }

  Widget questionsContainer({required BuildContext context}) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          word.questionsTitle,
          style: textTheme.titleSmall,
        ),
        Column(
          //List of question here
          children: List.generate(10, (index) {
            return Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                CollapsibleBloc(
                    //Widget used for the question
                    heading: Text("Put your question here",
                        style: textTheme.titleSmall!.copyWith(
                            fontSize: 18, color: ColorsPallete.blue80)),
                    //Content of the question
                    content: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          "Un abonnement chez Insidegolf donna accès à 100% des contenus training vidéos, plan d’entrainement,analyseur vidéo et testing d’entrainements.",
                          overflow: TextOverflow.clip,
                          style: textTheme.displayMedium,
                        ))),
                const SizedBox(
                  height: 10,
                )
              ],
            );
          }),
        )
      ],
    );
  }
}
