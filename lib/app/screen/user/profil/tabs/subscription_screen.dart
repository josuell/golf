import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/profil/subscription/subscription_model.dart';
import 'package:inside_golf_mobile/app/screen/purchase/purchase_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/subscription_tab_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_view.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart'
    hide CustomTabView;

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  SubscriptionModel? selectedSubscription;
  SubscriptionOfferModel? selectedOfferModel;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: CustomTabView(
          onIndexChanged: (index) {
            selectedSubscription =
                SubscriptionModel.defaultSubscriptions[index];
          },
          items: [
            TabItem(
                text: word.subscriptionSliver,
                widget: SubscriptionTabScreen(
                  subscription: SubscriptionModel.defaultSubscriptions[0],
                  offerSelected: (value) => setState(() {
                    selectedOfferModel = value;
                  }),
                )),
            TabItem(
                text: word.subscriptionPremium,
                widget: SubscriptionTabScreen(
                    subscription: SubscriptionModel.defaultSubscriptions[1],
                    offerSelected: (value) => setState(() {
                          selectedOfferModel = value;
                        })))
          ]),
      bottomSheet: Visibility(
        visible: selectedOfferModel != null,
        child: SizedBox(
          height: 133,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                CustomTextButton(
                    text: word.chooseOffer,
                    onPressed: () {
                      pushWithNavBar(
                          context,
                          MaterialPageRoute(
                              builder: (builder) => ChooseOfferScreen(
                                    title:
                                        "${word.subscription} ${selectedSubscription!.name}",
                                    leading: Container(
                                      width: 136,
                                      height: 126,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: Border.all(
                                              color: ColorsPallete.green30,
                                              width: 1),
                                          borderRadius:
                                              BorderRadius.circular(16)),
                                      padding: const EdgeInsets.all(8),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "${selectedOfferModel!.price}€",
                                            style: textTheme.titleSmall,
                                          ),
                                          Text(
                                            selectedOfferModel!.description,
                                            overflow: TextOverflow.clip,
                                            style: textTheme.displaySmall,
                                          )
                                        ],
                                      ),
                                    ),
                                    content: Text(
                                      selectedOfferModel!.title,
                                      overflow: TextOverflow.clip,
                                      textAlign: TextAlign.center,
                                      style: textTheme.displayMedium!.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white),
                                    ),
                                  )));
                    }),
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
