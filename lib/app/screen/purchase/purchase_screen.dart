import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/models/purchase/purchase_model.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class PurchaseScreen<T> extends StatefulWidget {
  final String title;
  final Widget? leading;
  final bool? leadingIsDynamic;
  final List<PurchaseModel<T>> children;
  const PurchaseScreen({
    super.key,
    required this.title,
    this.leading,
    required this.children,
    this.leadingIsDynamic = false,
  });

  @override
  State<PurchaseScreen> createState() => _PurchaseScreenState<T>();
}

class _PurchaseScreenState<T> extends State<PurchaseScreen> {
  bool isDiscountPrice = false;
  T? selectedPrice;
  Widget? leading;
  @override
  void initState() {
    super.initState();
    setState(() {
      if (widget.leading == null && widget.leadingIsDynamic == true) {
        leading = widget.children.first.title;
      } else if (widget.leading != null && widget.leadingIsDynamic == false) {
        leading = widget.leading;
      }
      selectedPrice = widget.children.first.value;
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 55,
        titleSpacing: 16,
        title: Text(
          word.confirmOfferTitle,
          style: textTheme.titleMedium,
        ),
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CustomBackButton(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      word.reductionCode,
                      style: textTheme.displayMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          border:
                              Border.all(color: ColorsPallete.blue80, width: 2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Center(
                            child: Icon(
                          Icons.question_mark,
                          size: 10,
                          color: ColorsPallete.blue80,
                        )),
                      ),
                    )
                  ],
                ),
                CustomTextField(
                  hintText: word.enterCodePlaceholder,
                  onChange: (value) {},
                  validator: (validator) => null,
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                      color: ColorsPallete.blue80,
                      borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: textTheme.titleSmall!
                            .copyWith(fontSize: 18, color: Colors.white),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            constraints: BoxConstraints(
                                maxWidth: MediaQuery.sizeOf(context).width / 2,
                                maxHeight: 140),
                            child: leading!,
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(left: 24),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: List.generate(widget.children.length,
                                    (index) {
                                  PurchaseModel model = widget.children[index];
                                  return SizedBox(
                                    width: double.maxFinite,
                                    child: RadioListTile(
                                      value: model.value,
                                      groupValue: selectedPrice,
                                      onChanged: (value) {
                                        setState(() {
                                          selectedPrice = value;
                                        });
                                        if (widget.leadingIsDynamic == true) {
                                          leading = model.title;
                                        }
                                      },
                                      title: model.child,
                                      activeColor: ColorsPallete.green60,
                                      contentPadding: EdgeInsets.zero,
                                    ),
                                  );
                                }),
                              ),
                            ),
                          )
                        ],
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
                                "444",
                                style: textTheme.titleSmall!.copyWith(
                                  fontSize: 18,
                                  color: Colors.white,
                                  decoration: isDiscountPrice
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                            ),
                            Visibility(
                              visible: isDiscountPrice,
                              child: ExpandedTextsBloc(
                                leading: Text(
                                  word.priceAfterPromo,
                                  style: textTheme.titleSmall!.copyWith(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                                ending: Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        "161",
                                        style: textTheme.titleSmall!.copyWith(
                                          fontSize: 18,
                                          color: ColorsPallete.green40,
                                        ),
                                      ),
                                      Text(
                                        "10% soit -17,90 d'économie",
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.clip,
                                        style: textTheme.titleSmall!.copyWith(
                                          fontSize: 18,
                                          color: ColorsPallete.green40,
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
                                "444",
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
                                "444",
                                style: textTheme.titleSmall!.copyWith(
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            ExpandedTextsBloc(
                              height: 50,
                              leading: Text(
                                word.total,
                                style: textTheme.titleSmall!.copyWith(
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                              ending: Text(
                                "444",
                                style: textTheme.titleSmall!.copyWith(
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                Text(
                  word.paymentMethod,
                  style: textTheme.titleMedium,
                ),
                const SizedBox(
                  height: 4,
                ),
                Text(
                  word.paymentMethodDescription,
                  style: textTheme.displayMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 24,
                ),
                CustomButton(
                    text: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          word.payWith,
                          style: textTheme.displayMedium,
                        ),
                        SvgPicture.asset(AppIconAssets.stripe)
                      ],
                    ),
                    onPressed: () {}),
                const SizedBox(
                  height: 16,
                ),
                CustomButton(
                  text: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        word.payWith,
                        style: textTheme.displayMedium,
                      ),
                      SvgPicture.asset(AppIconAssets.paypal)
                    ],
                  ),
                  onPressed: () {},
                ),
                const SizedBox(
                  height: 16,
                ),
                CustomButton(
                  text: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        word.payWith,
                        style: textTheme.displayMedium,
                      ),
                      SvgPicture.asset(AppIconAssets.googlePay)
                    ],
                  ),
                  onPressed: () {},
                ),
                const SizedBox(
                  height: 16,
                ),
                CustomButton(
                  text: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        word.payWith,
                        style: textTheme.displayMedium,
                      ),
                      SvgPicture.asset(AppIconAssets.applePay)
                    ],
                  ),
                  onPressed: () {},
                ),
                const SizedBox(
                  height: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
