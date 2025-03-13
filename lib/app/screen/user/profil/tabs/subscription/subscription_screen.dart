import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/models/purchase/subscription_model.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/subscription/subscription_tab_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

import '../../../../../widgets/bar/custom_app_bar.dart';

class SubscriptionScreen extends StatefulWidget {
  final bool? isFromPhysic;

  const SubscriptionScreen({
    super.key,
    this.isFromPhysic = false,
  });

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> with SingleTickerProviderStateMixin {
  List<SubscriptionOfferModel> offers = [];
  TabController? _tabController;
  int _index = 0;
  List<Widget>? subscriptionScreens;
  List<List<SubscriptionOfferModel>>? lastOffersSelected;
  late List<SubscriptionModel> details;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      details = SubscriptionModel.getSubscriptionDetails(context);
      lastOffersSelected = List.generate(details.length, (index) {
        var subscription = details[index];
        if (subscription.fixedPrice) {
          return subscription.offers!;
        }
        return [subscription.offers!.first];
      });
      subscriptionScreens = List.generate(details.length, (index) {
        return SubscriptionTabScreen(
          subscription: details[index],
          offerSelected: (value) {
            var subscription = details[index];
            if (!subscription.fixedPrice) {
              setState(() {
                lastOffersSelected![index] = [value];
                offers = [value];
              });
            }
          },
        );
      });
      offers = details[0].offers!;
      _tabController = TabController(length: 2, vsync: this);
      _tabController!.addListener(_tabIndexChanged);
    });
  }

  @override
  void dispose() {
    _tabController!.removeListener(_tabIndexChanged);
    super.dispose();
  }

  _tabIndexChanged() {
    if (_tabController!.indexIsChanging) {
      setState(() {
        _index = _tabController!.index;
        offers = lastOffersSelected![_tabController!.index];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: Scaffold(
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: _tabController == null
              ? const Center(
                  child: Loader(),
                )
              : Column(
                  children: [
                    Expanded(
                      child: CustomScrollView(
                        slivers: [
                          SliverAppBar(
                            expandedHeight: MediaQuery.of(context).size.height * 0.35,
                            pinned: true,
                            automaticallyImplyLeading: false,
                            elevation: 0,
                            flexibleSpace: Stack(children: [
                              FlexibleSpaceBar(
                                background: Image.asset(
                                  AppImageAssets.photo2,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              if (widget.isFromPhysic!)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 30.0),
                                  child: CustomAppBar(
                                    onPressed: () {
                                      Navigator.of(context).popUntil(ModalRoute.withName(PhysicConstants.startPhysicTesting));
                                    },
                                  ),
                                ),
                            ]),
                          ),
                          SliverList(
                            delegate: SliverChildListDelegate(
                              [
                                Column(
                                  children: [
                                    Container(
                                      height: 49,
                                      width: double.maxFinite,
                                      margin: const EdgeInsets.all(15),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: ColorsPallete.gray),
                                      child: TabBar(
                                        controller: _tabController,
                                        dividerColor: Colors.transparent,
                                        indicatorSize: TabBarIndicatorSize.tab,
                                        indicator: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                                blurRadius: 5, offset: const Offset(0, 4), spreadRadius: 0, color: Colors.black.withOpacity(0.06))
                                          ],
                                        ),
                                        unselectedLabelColor: ColorsPallete.gray70,
                                        labelColor: ColorsPallete.green60,
                                        labelStyle: textTheme.displaySmall!.copyWith(color: ColorsPallete.green60),
                                        tabAlignment: TabAlignment.fill,
                                        tabs: List.generate(
                                          details.length,
                                          (index) {
                                            return Text(details[index].name.toUpperCase());
                                          },
                                        ),
                                      ),
                                    ),
                                    subscriptionScreens![_index],
                                    Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: questionsContainer(context: context),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SafeArea(
                      top: false,
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          children: [
                            CustomTextButton(
                                text: word.chooseOffer,
                                onPressed: () {
                                  // pushWithNavBar(
                                  //   context,
                                  //   MaterialPageRoute(
                                  //     builder: (builder) => PurchaseScreen(
                                  //       offerModel: OfferModel(
                                  //         title: "Premium",
                                  //         description: "Description de l'abonnement",
                                  //       ),
                                  //     ),
                                  //   ),
                                  // );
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
        const SizedBox(height: 16),
        Column(children: [
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion1, word.subscriptionAnswer1),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion2, word.subscriptionAnswer2),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion3, word.subscriptionAnswer3),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion4, word.subscriptionAnswer4),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion5, word.subscriptionAnswer5),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion6, word.subscriptionAnswer6),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion7, word.subscriptionAnswer7),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion7, word.subscriptionAnswer8),
        ]),
      ],
    );
  }

  Column questionAndAnswerColumn(TextTheme textTheme, String question, String answer) {
    return Column(
      children: [
        CollapsibleBloc(
            heading: Text(question,
                style: textTheme.titleSmall!.copyWith(
                  fontSize: 16,
                  color: ColorsPallete.blue80,
                  height: 1.0,
                )),
            content: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  answer,
                  overflow: TextOverflow.clip,
                  style: textTheme.displayMedium!.copyWith(
                    fontSize: 14,
                  ),
                ))),
      ],
    );
  }
}
