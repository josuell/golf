import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/models/purchase/purchase_model.dart';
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
