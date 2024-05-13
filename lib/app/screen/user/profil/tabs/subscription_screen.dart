import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/models/profil/subscription/subscription_model.dart';
import 'package:inside_golf_mobile/app/screen/purchase/purchase_model.dart';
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

class _SubscriptionScreenState extends State<SubscriptionScreen>
    with SingleTickerProviderStateMixin {
  List<SubscriptionOfferModel> offers = [];
  late TabController _tabController;
  int _index = 0;
  List<Widget>? subscriptionScreens;
  List<List<SubscriptionOfferModel>>? lastOffersSelected;

  @override
  void initState() {
    super.initState();
    lastOffersSelected =
        List.generate(SubscriptionModel.defaultSubscriptions.length, (index) {
      var subscription = SubscriptionModel.defaultSubscriptions[index];
      if (subscription.fixedPrice) {
        return subscription.offers!;
      }
      return [subscription.offers!.first];
    });
    subscriptionScreens =
        List.generate(SubscriptionModel.defaultSubscriptions.length, (index) {
      return SubscriptionTabScreen(
        subscription: SubscriptionModel.defaultSubscriptions[index],
        offerSelected: (value) {
          var subscription = SubscriptionModel.defaultSubscriptions[index];
          if (!subscription.fixedPrice) {
            setState(() {
              lastOffersSelected![index] = [value];
              offers = [value];
            });
          }
        },
      );
    });
    offers = SubscriptionModel.defaultSubscriptions[0].offers!;
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _index = _tabController.index;
          offers = lastOffersSelected![_tabController.index];
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        margin: const EdgeInsets.only(bottom: 100),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.asset(
                      AppImageAssets.photo2,
                      fit: BoxFit.cover,
                      width: double.maxFinite,
                      height: 300,
                    ),
                    Container(
                      height: 49,
                      width: double.maxFinite,
                      margin: const EdgeInsets.all(15),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: ColorsPallete.grey),
                      child: TabBar(
                          controller: _tabController,
                          dividerColor: Colors.transparent,
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicator: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                  blurRadius: 5,
                                  offset: const Offset(0, 4),
                                  spreadRadius: 0,
                                  color: Colors.black.withOpacity(0.06))
                            ],
                          ),
                          unselectedLabelColor: ColorsPallete.grey70,
                          labelColor: ColorsPallete.green60,
                          labelStyle: textTheme.displaySmall!
                              .copyWith(color: ColorsPallete.green60),
                          tabAlignment: TabAlignment.fill,
                          tabs: List.generate(
                              SubscriptionModel.defaultSubscriptions.length,
                              (index) {
                            return Text(SubscriptionModel
                                .defaultSubscriptions[index].name
                                .toUpperCase());
                          })),
                    ),
                    subscriptionScreens![_index],
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: questionsContainer(context: context),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(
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
                                  builder: (builder) => PurchaseScreen(
                                        title:
                                            "${word.subscription} ${SubscriptionModel.defaultSubscriptions[_index].name}",
                                        leadingIsDynamic: true,
                                        children: List.generate(offers.length,
                                            (index) {
                                          var offer = offers[index];
                                          return PurchaseModel(
                                              value: offer,
                                              child: Text(
                                                offer.title,
                                                overflow: TextOverflow.clip,
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              title: Container(
                                                width: 134,
                                                height: 126,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                    border: Border.all(
                                                        color: ColorsPallete
                                                            .green60,
                                                        width: 2),
                                                    color: Colors.white),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      offer.price.toString(),
                                                      style:
                                                          textTheme.titleSmall,
                                                    ),
                                                    Text(
                                                      offer.description,
                                                      overflow:
                                                          TextOverflow.clip,
                                                      textAlign:
                                                          TextAlign.center,
                                                    )
                                                  ],
                                                ),
                                              ));
                                        }),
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
          ],
        ),
      ),
    );
  }

  PurchaseModel purchaseWidget({
    required TextTheme textTheme,
    required SubscriptionOfferModel model,
  }) {
    return PurchaseModel(
        value: model,
        child: Text(
          model.title,
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
          style: textTheme.displayMedium!
              .copyWith(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        title: Container(
          width: 136,
          height: 126,
          decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: ColorsPallete.green30, width: 1),
              borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "${model.price}",
                style: textTheme.titleSmall,
              ),
              Text(
                model.description,
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
                style: textTheme.displaySmall,
              )
            ],
          ),
        ));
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
                            fontSize: 16, color: ColorsPallete.blue80)),
                    //Content of the question
                    content: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          "Un abonnement chez Insidegolf donna accès à 100% des contenus training vidéos, plan d’entrainement,analyseur vidéo et testing d’entrainements.",
                          overflow: TextOverflow.clip,
                          style: textTheme.displayMedium!.copyWith(
                            fontSize: 14,
                          ),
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
