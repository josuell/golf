import 'package:flutter/material.dart';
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
    return ((price.promoReductionRate ?? 1) * price.price) / 100;
  }

  double totalPrice(PriceModel price) {
    return price.price - currencyWithPromo(price);
  }

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.priceList[0];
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
          SizedBox(
            height: 136,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                widget.isOffer!
                    ? Container(
                        width: 136,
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
                            Text(
                              FormatStringUtils.formatCurrencyToEuro(
                                _selectedValue.price,
                              ),
                              style: textTheme.titleSmall!.copyWith(
                                fontSize: 20,
                                color: ColorsPallete.blue80,
                              ),
                            ),
                            Text(
                              "(${_selectedValue.interval!})",
                              style: textTheme.displaySmall!.copyWith(
                                fontSize: 8,
                                color: ColorsPallete.blue80,
                              ),
                            ),
                          ],
                        ),
                      )
                    : Image.asset(AppImageAssets.swing),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 24),
                    child: ListView(
                      children: widget.priceList.map((element) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Radio<PriceModel>(
                                  value: element,
                                  groupValue: _selectedValue,
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedValue = value!;
                                    });
                                    widget.onCallback(_selectedValue);
                                  },
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  activeColor: ColorsPallete.green60,
                                  autofocus: true,
                                ),
                                Text(
                                  element.price.toString(),
                                  style: textTheme.displaySmall!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: ColorsPallete.white,
                                  ),
                                ),
                              ],
                            ),
                            Visibility(
                              visible: widget.isOffer!,
                              child: Container(
                                margin: const EdgeInsets.only(left: 10),
                                child: Text(
                                  element.interval!,
                                  style: textTheme.displaySmall!.copyWith(
                                    color: ColorsPallete.white,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          CollapsibleBloc(
            iconSize: 27,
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
                      _selectedValue.price,
                    ),
                    textAlign: TextAlign.center,
                    style: textTheme.titleSmall!.copyWith(
                      fontSize: 18,
                      color: Colors.white,
                      decorationColor: ColorsPallete.white,
                      decorationThickness: 2,
                      decoration: widget.isPromo!
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.isPromo!,
                  child: ExpandedTextsBloc(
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
                        children: [
                          Text(
                            FormatStringUtils.formatCurrencyToEuro(
                              totalPrice(_selectedValue),
                            ),
                            style: textTheme.displayMedium!.copyWith(
                              color: ColorsPallete.green40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            word.promoText(
                              _selectedValue.promoReductionRate!,
                              currencyWithPromo(_selectedValue),
                            ),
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
                ExpandedTextsBloc(
                  height: 50,
                  leading: Text(
                    word.ht,
                    style: textTheme.titleSmall!.copyWith(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                  ending: Text(
                    FormatStringUtils.formatCurrencyToEuro(
                      calculateHT(
                        _selectedValue.price,
                        20,
                      ),
                    ),
                    style: textTheme.titleSmall!.copyWith(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
                ExpandedTextsBloc(
                  height: 50,
                  leading: Text(
                    word.tva,
                    style: textTheme.titleSmall!.copyWith(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                  ending: Text(
                    FormatStringUtils.formatCurrencyToEuro(
                      calculateTVA(
                        _selectedValue.price,
                        20,
                      ),
                    ),
                    style: textTheme.titleSmall!.copyWith(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.isPromo!,
                  child: ExpandedTextsBloc(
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
                        totalPrice(_selectedValue),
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
