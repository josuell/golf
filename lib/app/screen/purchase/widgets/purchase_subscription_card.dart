import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/purchase/promotion_model.dart';
import 'package:inside_golf_mobile/app/models/purchase/subscription_model.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';

class PurchaseSubscriptionCard extends StatefulWidget {
  final String title;
  final SubscriptionModel subscriptionModel;
  final PromotionModel? promotionModel;
  final bool? isPromo;
  final void Function()? onCallback;

  const PurchaseSubscriptionCard({
    super.key,
    required this.title,
    this.isPromo = false,
    this.promotionModel,
    this.onCallback,
    required this.subscriptionModel,
  });

  @override
  State<PurchaseSubscriptionCard> createState() => _PurchaseSubscriptionCardState();
}

class _PurchaseSubscriptionCardState extends State<PurchaseSubscriptionCard> {
  double currencyWithPromo() {
    double promoRate = widget.promotionModel != null ? widget.promotionModel!.promoReductionRate! : 0;
    return ((promoRate) * (widget.subscriptionModel.reducedPrice! > 0 ? widget.subscriptionModel.reducedPrice! : widget.subscriptionModel.price!)) /
        100;
  }

  double totalPrice() {
    return ((widget.subscriptionModel.reducedPrice! > 0 ? widget.subscriptionModel.reducedPrice! : widget.subscriptionModel.price!) -
            currencyWithPromo()) *
        12;
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(color: ColorsPallete.blue80, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${word.subscription} ${widget.title}",
            style: textTheme.titleSmall!.copyWith(
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.maxFinite,
            height: 136,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: ColorsPallete.green60,
              ),
              color: ColorsPallete.white,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Visibility(
                  visible: widget.subscriptionModel.reducedPrice! > 0,
                  child: Column(
                    children: [
                      Text(
                        "${FormatStringUtils.formatCurrencyToEuro(
                          widget.subscriptionModel.reducedPrice! * 12,
                        )} / ${word.year}",
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 20,
                          color: ColorsPallete.blue80,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "${word.insteadOf} ",
                            style: textTheme.titleSmall!.copyWith(
                              fontSize: 20,
                              color: ColorsPallete.blue80,
                            ),
                          ),
                          Text(
                            "${FormatStringUtils.formatCurrencyToEuro(widget.subscriptionModel.price! * 12)}/ ${word.year}",
                            style: textTheme.titleSmall!.copyWith(
                              fontSize: 20,
                              decoration: TextDecoration.lineThrough,
                              color: ColorsPallete.blue80,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: widget.subscriptionModel.reducedPrice! == 0,
                  child: Text(
                    "${FormatStringUtils.formatCurrencyToEuro(
                      widget.subscriptionModel.price! * 12,
                    )} / ${word.year}",
                    style: textTheme.titleSmall!.copyWith(
                      fontSize: 20,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                ),
              ],
            ),
          ),
          CollapsibleBloc(
            iconSize: 25,
            iconColor: Colors.white,
            content: Column(
              children: [
                ExpandedTextsBloc(
                  height: 50,
                  leading: Text(
                    word.priceTTC,
                    style: textTheme.titleSmall!.copyWith(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                  ending: Text(
                    FormatStringUtils.formatCurrencyToEuro(
                        (widget.subscriptionModel.reducedPrice! > 0 ? widget.subscriptionModel.reducedPrice! : widget.subscriptionModel.price!) * 12),
                    style: textTheme.titleSmall!.copyWith(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.isPromo!,
                  child: ExpandedTextsBloc(
                    height: 70,
                    leading: Expanded(
                      child: Text(
                        word.priceAfterPromo,
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    ending: Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            FormatStringUtils.formatCurrencyToEuro(
                              totalPrice(),
                            ),
                            style: textTheme.displayMedium!.copyWith(
                              color: ColorsPallete.green40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "·\t${word.promoText(
                              widget.promotionModel != null ? widget.promotionModel!.promoReductionRate!.toInt() : 1,
                              (currencyWithPromo() * 12),
                            )}",
                            textAlign: TextAlign.end,
                            overflow: TextOverflow.clip,
                            style: textTheme.displayMedium!.copyWith(
                              color: ColorsPallete.green40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.isPromo!,
                  child: ExpandedTextsBloc(
                    addDivider: false,
                    height: 50,
                    leading: Text(
                      word.total,
                      style: textTheme.titleSmall!.copyWith(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                    ending: Text(
                      FormatStringUtils.formatCurrencyToEuro(
                        totalPrice(),
                      ),
                      style: textTheme.titleSmall!.copyWith(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
