import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/subscription/provider/subscription_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/purchase/offer_model.dart';
import 'package:inside_golf_mobile/app/models/purchase/price_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class PurchaseScreen extends StatefulWidget {
  final OfferModel offerModel;
  final bool? isOffer;
  const PurchaseScreen({
    super.key,
    required this.offerModel,
    this.isOffer = true,
  });

  @override
  State<PurchaseScreen> createState() => _PurchaseScreenState();
}

class _PurchaseScreenState<T> extends State<PurchaseScreen> {
  bool isPromo = false;
  TextEditingController promoCode = TextEditingController();
  PriceModel? _selectedValue;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer2<SubscriptionProvider, ProfilProvider>(
        builder: (context, subscriptionProvider, profilProvider, _) {
      return LoaderWrapper(
        isLoading: subscriptionProvider.isLoading,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            toolbarHeight: 55,
            titleSpacing: 16,
            title: Text(
              word.confirmOffer,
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
                    CustomTextField(
                      controller: promoCode,
                      hintText: word.enterCodePlaceholder,
                      labelText: word.reductionCode,
                      tooltipMessage: "Misy tooltip",
                      onChange: (value) {
                        setState(() {
                          promoCode.text = value;
                        });
                      },
                      validator: (validator) => null,
                    ),
                    Visibility(
                      visible: promoCode.text.isNotEmpty,
                      child: CustomTextButton(
                        text: word.validate,
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    // Expanded(
                    //   child: PurchaseCard(
                    //     title: widget.isOffer!
                    //         ? "${word.subscription} ${widget.offerModel.title}"
                    //         : "${word.formation} ${widget.offerModel.title}",
                    //     priceList: widget.offerModel.prices ?? [],
                    //     isOffer: widget.isOffer,
                    //     isPromo: isPromo,
                    //     onCallback: (price) {
                    //       SchedulerBinding.instance.addPostFrameCallback((_) {
                    //         setState(() {
                    //           _selectedValue = price;
                    //         });
                    //       });
                    //     },
                    //   ),
                    // ),
                    const SizedBox(
                      height: 16,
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
                          SvgPicture.asset(AppIconAssets.stripe),
                        ],
                      ),
                      onPressed: () async {
                        try {
                          await subscriptionProvider.initPaymentSheet(
                            currency: "eur",
                            amount: 200, //_selectedValue!.price,
                            description:
                                "Test Payment Mobile", //widget.offerModel.description,
                            email: profilProvider.profil.email,
                          );
                          await Stripe.instance.presentPaymentSheet();
                        } catch (e) {
                          print(e);
                        }
                      },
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
        ),
      );
    });
  }
}
