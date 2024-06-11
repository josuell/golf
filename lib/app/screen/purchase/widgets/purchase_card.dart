import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/models/purchase/price_model.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';

class PurchaseCard extends StatefulWidget {
  final String title;
  final bool? leadingIsImage;
  final List<PriceModel> priceList;
  final bool? isPromo;
  final bool? isOffer;
  final void Function(PriceModel price) onCallback;

  const PurchaseCard({
    super.key,
    required this.title,
    this.leadingIsImage,
    this.isPromo = false,
    required this.priceList,
    this.isOffer = true,
    required this.onCallback,
  });

  @override
  State<PurchaseCard> createState() => _PurchaseCardState();
}

class _PurchaseCardState extends State<PurchaseCard> {
  PriceModel _selectedValue = PriceModel(price: 0);

  double calculateHT(double ttc, double tvaPourcentage) {
    return ttc / (1 + (tvaPourcentage / 100));
  }

  double calculateTVA(double ttc, double tvaPourcentage) {
    return ttc - calculateHT(ttc, tvaPourcentage);
  }

  double calculateTTC(double ht, double tvaPourcentage) {
    return ht * (1 + (tvaPourcentage / 100));
  }

  double currencyWithPromo(PriceModel price) {
    return (price.promoReductionRate! * price.price) / 100;
  }

  double totalPrice(PriceModel price) {
    return price.price - currencyWithPromo(price);
  }

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.priceList[0];
    widget.onCallback(_selectedValue);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: ColorsPallete.blue80, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.isOffer!
                ? "${word.subscription} ${widget.title.toUpperCase()}"
                : widget.title,
            style: textTheme.titleSmall!.copyWith(
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              widget.isOffer!
                  ? Container(
                      width: 136,
                      height: 136,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            FormatStringUtils.formatCurrencyToEuro(
                              _selectedValue.price,
                            ),
                          ),
                          Text(_selectedValue.interval!),
                        ],
                      ),
                    )
                  : Image.asset(AppImageAssets.swing),
              Container(
                margin: const EdgeInsets.only(left: 24),
                child: ListView.builder(
                  itemCount: widget.priceList.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: double.maxFinite,
                      child: Column(
                        children: [
                          RadioListTile<PriceModel>(
                            value: widget.priceList[index],
                            groupValue: _selectedValue,
                            onChanged: (value) {
                              setState(() {
                                _selectedValue = value!;
                              });
                              widget.onCallback(_selectedValue);
                            },
                            title: Text(
                              widget.priceList[index].price.toString(),
                            ),
                            activeColor: ColorsPallete.green60,
                            contentPadding: EdgeInsets.zero,
                          ),
                          Visibility(
                            visible: widget.isOffer!,
                            child: Text(widget.priceList[index].interval!),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          // CollapsibleBloc(
          //   iconSize: 27,
          //   iconColor: Colors.white,
          //   content: Column(
          //     children: [
          //       ExpandedTextsBloc(
          //         height: 50,
          //         leading: Text(
          //           word.priceTTC,
          //           style: textTheme.titleSmall!.copyWith(
          //             fontSize: 18,
          //             color: Colors.white,
          //           ),
          //         ),
          //         ending: Text(
          //           FormatStringUtils.formatCurrencyToEuro(
          //               _selectedValue.price),
          //           style: textTheme.titleSmall!.copyWith(
          //             fontSize: 18,
          //             color: Colors.white,
          //             decoration: widget.isPromo!
          //                 ? TextDecoration.lineThrough
          //                 : TextDecoration.none,
          //           ),
          //         ),
          //       ),
          //       Visibility(
          //         visible: widget.isPromo!,
          //         child: ExpandedTextsBloc(
          //           leading: Text(
          //             word.priceAfterPromo,
          //             style: textTheme.titleSmall!.copyWith(
          //               fontSize: 18,
          //               color: Colors.white,
          //             ),
          //           ),
          //           ending: Expanded(
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.end,
          //               children: [
          //                 Text(
          //                   FormatStringUtils.formatCurrencyToEuro(
          //                     totalPrice(_selectedValue),
          //                   ),
          //                   style: textTheme.titleSmall!.copyWith(
          //                     fontSize: 18,
          //                     color: ColorsPallete.green40,
          //                   ),
          //                 ),
          //                 Text(
          //                   word.promoText(
          //                     _selectedValue.promoReductionRate!,
          //                     currencyWithPromo(_selectedValue),
          //                   ),
          //                   textAlign: TextAlign.end,
          //                   overflow: TextOverflow.clip,
          //                   style: textTheme.titleSmall!.copyWith(
          //                     fontSize: 18,
          //                     color: ColorsPallete.green40,
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ),
          //       ),
          //       ExpandedTextsBloc(
          //         height: 50,
          //         leading: Text(
          //           word.ht,
          //           style: textTheme.titleSmall!.copyWith(
          //             fontSize: 18,
          //             color: Colors.white,
          //           ),
          //         ),
          //         ending: Text(
          //           FormatStringUtils.formatCurrencyToEuro(
          //             calculateHT(
          //               _selectedValue.price,
          //               20,
          //             ),
          //           ),
          //           style: textTheme.titleSmall!.copyWith(
          //             fontSize: 18,
          //             color: Colors.white,
          //           ),
          //         ),
          //       ),
          //       ExpandedTextsBloc(
          //         height: 50,
          //         leading: Text(
          //           word.tva,
          //           style: textTheme.titleSmall!.copyWith(
          //             fontSize: 18,
          //             color: Colors.white,
          //           ),
          //         ),
          //         ending: Text(
          //           FormatStringUtils.formatCurrencyToEuro(
          //             calculateTVA(
          //               _selectedValue.price,
          //               20,
          //             ),
          //           ),
          //           style: textTheme.titleSmall!.copyWith(
          //             fontSize: 18,
          //             color: Colors.white,
          //           ),
          //         ),
          //       ),
          //       Visibility(
          //         visible: widget.isPromo!,
          //         child: ExpandedTextsBloc(
          //           height: 50,
          //           leading: Text(
          //             word.total,
          //             style: textTheme.titleSmall!.copyWith(
          //               fontSize: 18,
          //               color: Colors.white,
          //             ),
          //           ),
          //           ending: Text(
          //             FormatStringUtils.formatCurrencyToEuro(
          //               totalPrice(_selectedValue),
          //             ),
          //             style: textTheme.titleSmall!.copyWith(
          //               fontSize: 18,
          //               color: Colors.white,
          //             ),
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // )
        ],
      ),
    );
  }
}
