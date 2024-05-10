import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/profil/subscription/subscription_model.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class SubscriptionTabScreen extends StatefulWidget {
  final SubscriptionModel subscription;
  final Function(SubscriptionOfferModel value)? offerSelected;
  static SubscriptionOfferModel? _defaultSelected;
  SubscriptionTabScreen({
    super.key,
    required this.subscription,
    this.offerSelected,
  }) {
    if (subscription.offers != null &&
        subscription.offers!.isNotEmpty &&
        !subscription.fixedPrice) {
      _defaultSelected = subscription.offers![0];
      offerSelected!(_defaultSelected!);
    }
  }

  @override
  State<SubscriptionTabScreen> createState() => _SubscriptionTabScreenState();
}

class _SubscriptionTabScreenState extends State<SubscriptionTabScreen> {
  SubscriptionOfferModel? selectedOffer;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      selectedOffer = SubscriptionTabScreen._defaultSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme theme = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.all(12),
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
                  "${word.subscription} ${widget.subscription.name}"
                      .toUpperCase(),
                  style: theme.titleSmall!.copyWith(fontSize: 18),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  child: widget.subscription.fixedPrice
                      ? Column(
                          children: [
                            Text(
                              "${widget.subscription.crossedOutPrice}\$/mois",
                              style: theme.titleSmall!.copyWith(
                                  fontSize: 18,
                                  decoration: TextDecoration.lineThrough),
                            ),
                            Text(
                              "${widget.subscription.price}\$/mois",
                              style: theme.titleSmall!.copyWith(
                                  fontSize: 18, color: ColorsPallete.red40),
                            ),
                            Text(
                              "soit ${widget.subscription.price! * 12} pour 1 ans",
                              style: theme.labelSmall,
                            ),
                            Text(
                              "${widget.subscription.promotionalOffer}",
                              style: theme.labelMedium!.copyWith(
                                  color: ColorsPallete.red40, fontSize: 8),
                            ),
                            Text(
                              "${widget.subscription.promotionalOfferDescription}",
                              style: theme.labelLarge!
                                  .copyWith(fontWeight: FontWeight.bold),
                            )
                          ],
                        )
                      : Column(
                          children: List.generate(
                              widget.subscription.offers!.length, (index) {
                            SubscriptionOfferModel offer =
                                widget.subscription.offers![index];
                            return RadioListTile<SubscriptionOfferModel>(
                              value: offer,
                              groupValue: selectedOffer,
                              activeColor: ColorsPallete.green60,
                              onChanged: (value) {
                                setState(() {
                                  selectedOffer = value;
                                });
                                if (widget.offerSelected != null) {
                                  widget.offerSelected!(value!);
                                }
                              },
                              title: Column(
                                children: [
                                  Text(
                                    offer.title,
                                    style: theme.titleSmall!
                                        .copyWith(fontSize: 16),
                                  ),
                                  Text(
                                    offer.description,
                                    style: theme.labelSmall,
                                  )
                                ],
                              ),
                            );
                          }),
                        ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(widget.subscription.plans.length, (index) {
              List<OfferPlanModel> list = widget.subscription.plans[index].list;
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  children: [
                    Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(list.length, (index) {
                          OfferPlanModel plan = list[index];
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
                                width: (MediaQuery.of(context).size.width / 2) -
                                    50,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: List.generate(
                                      plan.descriptions.length, (index) {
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
            }),
          )
        ],
      ),
    );
  }
}
