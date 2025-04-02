import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/subscription/provider/subscription_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/purchase/promotion_model.dart';
import 'package:inside_golf_mobile/app/models/purchase/subscription_model.dart';
import 'package:inside_golf_mobile/app/screen/purchase/widgets/purchase_subscription_card.dart';
import 'package:inside_golf_mobile/app/screen/splash_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/payment_configuration.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class PurchaseSubscriptionScreen extends StatefulWidget {
  final SubscriptionModel subscriptionModel;
  const PurchaseSubscriptionScreen({
    super.key,
    required this.subscriptionModel,
  });

  @override
  State<PurchaseSubscriptionScreen> createState() => _PurchaseSubscriptionScreenState();
}

class _PurchaseSubscriptionScreenState<T> extends State<PurchaseSubscriptionScreen> {
  bool isPromo = false;
  bool isPromoCodeValidate = false;
  TextEditingController promoCode = TextEditingController();
  PromotionModel? _selectedPromotionValue;
  String code = "";

  final _formKey = GlobalKey<FormState>();

  bool wrongPromoCode = true;

  String defaultGooglePayConfiguration = "";
  String defaultApplePayConfiguration = "";

  @override
  initState() {
    super.initState();
    defaultGooglePayConfiguration = jsonEncode(defaultGooglePay);
    defaultApplePayConfiguration = jsonEncode(defaultApplePay);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer2<SubscriptionProvider, ProfilProvider>(builder: (context, subscriptionProvider, profilProvider, _) {
      return LoaderWrapper(
        isLoading: subscriptionProvider.isLoading,
        child: Scaffold(
          appBar: AppBar(
            toolbarHeight: 0,
          ),
          body: SafeArea(
            child: Column(
              children: [
                const CustomAppBar(),
                Expanded(
                  child: ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            PurchaseSubscriptionCard(
                              title: widget.subscriptionModel.name!,
                              subscriptionModel: widget.subscriptionModel,
                              promotionModel: _selectedPromotionValue,
                              isPromo: isPromoCodeValidate,
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Visibility(
                              visible: widget.subscriptionModel.promotionOffer!.isNotEmpty,
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  children: [
                                    CustomTextField(
                                      controller: promoCode,
                                      hintText: word.enterCodePlaceholder,
                                      labelText: word.reductionCode,
                                      tooltipMessage: "Misy tooltip",
                                      showInfoIcon: false,
                                      enableInput: !isPromo,
                                      onChange: (value) {
                                        setState(() {
                                          promoCode.text = value;
                                        });
                                      },
                                      validator: (validator) {
                                        bool isPromoCodeExist = false;
                                        PromotionModel promotionValue = PromotionModel();
                                        for (var element in widget.subscriptionModel.promotionOffer!) {
                                          if (validator! == element.promoCode!) {
                                            isPromoCodeExist = true;
                                            promotionValue = element;
                                          }
                                        }

                                        if (!isPromoCodeExist) {
                                          return {
                                            InputFormType.error: word.wrongPromoCode,
                                          };
                                        } else {
                                          setState(() {
                                            _selectedPromotionValue = promotionValue;
                                          });
                                          return {
                                            InputFormType.normal: "",
                                          };
                                        }
                                      },
                                      fieldValidatorStatus: (hasError) {
                                        setState(() {
                                          wrongPromoCode = hasError;
                                        });
                                      },
                                    ),
                                    Visibility(
                                      visible: promoCode.text.isNotEmpty || (!isPromoCodeValidate && isPromo),
                                      child: Column(
                                        children: [
                                          const SizedBox(
                                            height: 16,
                                          ),
                                          IgnorePointer(
                                            ignoring: promoCode.text.isEmpty,
                                            child: CustomTextButton(
                                              text: word.validate,
                                              backgroundColor: promoCode.text.isEmpty ? ColorsPallete.gray40 : ColorsPallete.green60,
                                              onPressed: () {
                                                int ellapsedTime =
                                                    _selectedPromotionValue!.promoExpireAt!.dateTime!.difference(DateTime.now()).inSeconds;
                                                if (_formKey.currentState!.validate()) {
                                                  if (((_selectedPromotionValue!.promoCodeMaxUsage != null) && ellapsedTime <= 0) ||
                                                      ((_selectedPromotionValue!.promoCodeMaxUsage != null) &&
                                                          (_selectedPromotionValue!.timesRedeemed! >= _selectedPromotionValue!.promoCodeMaxUsage!))) {
                                                    errorDialog(word.invalidPromoCode);
                                                  } else if ((_selectedPromotionValue!.promoCodeMaxUsage == null) && (ellapsedTime <= 0)) {
                                                    errorDialog(word.invalidPromoCode);
                                                  } else {
                                                    setState(() {
                                                      isPromo = true;
                                                      isPromoCodeValidate = true;
                                                    });
                                                  }
                                                }
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Visibility(
                              visible: isPromo && (_selectedPromotionValue!.promoReductionRate! == 100),
                              child: Column(
                                children: [
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  Text(
                                    word.activateSubscription,
                                    style: textTheme.titleMedium,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  CustomTextButton(
                                    text: word.activate,
                                    backgroundColor: ColorsPallete.blue80,
                                    onPressed: () async {
                                      await activateSubscription(
                                        word,
                                        subscriptionProvider,
                                        isActivation: true,
                                        stripePriceId: widget.subscriptionModel.reducedPrice! > 0
                                            ? widget.subscriptionModel.reducedPriceStripePriceId
                                            : widget.subscriptionModel.stripePriceId,
                                      );
                                    },
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Visibility(
                              visible: (isPromo && (_selectedPromotionValue!.promoReductionRate! < 100)) || !isPromo,
                              child: Column(
                                children: [
                                  Text(
                                    word.paymentMethod,
                                    style: textTheme.titleMedium,
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Text(
                                    word.paymentMethodDescription,
                                    style: textTheme.displayMedium!.copyWith(fontWeight: FontWeight.bold),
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
                                      await stripeOperation(
                                        word,
                                        subscriptionProvider,
                                      );
                                    },
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  // CustomButton(
                                  //   text: Row(
                                  //     mainAxisAlignment: MainAxisAlignment.center,
                                  //     children: [
                                  //       Text(
                                  //         word.payWith,
                                  //         style: textTheme.displayMedium,
                                  //       ),
                                  //       SvgPicture.asset(AppIconAssets.paypal)
                                  //     ],
                                  //   ),
                                  //   onPressed: () {},
                                  // ),
                                  // const SizedBox(
                                  //   height: 16,
                                  // ),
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
                                    onPressed: () async {
                                      await stripeOperation(
                                        word,
                                        subscriptionProvider,
                                      );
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
                                        SvgPicture.asset(AppIconAssets.applePay)
                                      ],
                                    ),
                                    onPressed: () async {
                                      await stripeOperation(
                                        word,
                                        subscriptionProvider,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  void navigateTo(Widget screen) {
    pushReplacementWithNavBar(
      context,
      MaterialPageRoute(
        builder: (_) => screen,
      ),
    );
  }

  double currencyWithPromo() {
    double promoRate = _selectedPromotionValue != null ? _selectedPromotionValue!.promoReductionRate! : 0;
    return ((promoRate) * (widget.subscriptionModel.reducedPrice! > 0 ? widget.subscriptionModel.reducedPrice! : widget.subscriptionModel.price!)) /
        100;
  }

  double totalPrice() {
    return ((widget.subscriptionModel.reducedPrice! > 0 ? widget.subscriptionModel.reducedPrice! : widget.subscriptionModel.price!) -
            currencyWithPromo()) *
        12;
  }

  Future<void> activateSubscription(
    AppLocalizations word,
    SubscriptionProvider subscriptionProvider, {
    bool? isActivation = false,
    String? stripePriceId = "",
  }) async {
    try {
      await subscriptionProvider.activateSubscription(
        offerUuid: widget.subscriptionModel.uuid!,
        promoCode: _selectedPromotionValue != null ? _selectedPromotionValue!.promoCode! : "",
        reducedPrice: totalPrice(),
        stripePriceId: stripePriceId,
      );
      successDialog(
        isActivation! ? word.programActivationSuccess : word.paymentSucces,
        autoClosed: false,
        onCallback: (ctx) async {
          restartApp();
        },
      );
    } catch (e) {
      if (e.toString().contains("Activate Error")) {
        refetch(word, subscriptionProvider, isActivation: isActivation, stripePriceId: stripePriceId);
      } else {
        errorDialog(
          word.paymentErrorOnInit,
          onCallback: () {
            subscriptionProvider.onLoading(false);
          },
        );
      }
    }
  }

  Future<void> stripeOperation(
    AppLocalizations word,
    SubscriptionProvider subscriptionProvider,
  ) async {
    try {
      await subscriptionProvider.initPaymentSheet(
        currency: "eur",
        amount: totalPrice(),
        description: widget.subscriptionModel.name!,
        priceId: widget.subscriptionModel.reducedPrice! > 0
            ? widget.subscriptionModel.reducedPriceStripePriceId!
            : widget.subscriptionModel.stripePriceId!,
        customerID: widget.subscriptionModel.customerID,
      );
      await Stripe.instance.presentPaymentSheet();
      await activateSubscription(word, subscriptionProvider);
    } on StripeException catch (e) {
      if (e.error.code.name.toLowerCase().contains("canceled")) {
        subscriptionProvider.onLoading(false);
      } else {
        errorDialog(
          word.paymentError,
          onCallback: () {
            subscriptionProvider.onLoading(false);
          },
        );
      }
    } catch (e) {
      if (e.toString().contains("Activate Error")) {
        refetch(word, subscriptionProvider);
      } else {
        errorDialog(
          word.paymentErrorOnInit,
          onCallback: () {
            subscriptionProvider.onLoading(false);
          },
        );
      }
    }
  }

  Future<void> refetch(
    AppLocalizations word,
    SubscriptionProvider subscriptionProvider, {
    bool? isActivation = false,
    String? stripePriceId = "",
  }) async {
    double price = widget.subscriptionModel.reducedPrice! > 0 ? widget.subscriptionModel.reducedPrice! : widget.subscriptionModel.price!;
    double priceF = isPromo ? (price - _selectedPromotionValue!.promoReductionRate!) : price;
    Future.delayed(const Duration(seconds: 2), () {
      DialogUtils.showMessageDialog(
        context,
        text: word.errorOnActivateSubscription,
        primaryButtonText: word.reload,
        primaryButtonColor: ColorsPallete.blue80,
        dialogType: DialogType.error,
        addCancelButton: true,
        primaryButtonAction: (ctx) async {
          await subscriptionProvider
              .activateSubscription(
            offerUuid: widget.subscriptionModel.uuid!,
            promoCode: _selectedPromotionValue!.promoCode ?? "",
            reducedPrice: priceF,
            stripePriceId: stripePriceId,
          )
              .then((value) {
            Future.delayed(const Duration(milliseconds: 700), () {
              successDialog(
                isActivation! ? word.programActivationSuccess : word.paymentSucces,
                autoClosed: false,
                onCallback: (ctx) async {
                  restartApp();
                },
              );
            });
          }).onError((error, stackTrace) {
            refetch(word, subscriptionProvider, isActivation: isActivation);
          });
        },
      );
    });
  }

  Future<void> restartApp() async {
    // SharedPreferencesUtils.instance.deletePreferencesKey(SharedPreferenceKey.topTen);
    // SharedPreferencesUtils.instance.deletePreferencesKey(SharedPreferenceKey.topTenDate);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const SplashScreen()),
      (route) => false,
    );
  }

  void successDialog(
    String message, {
    void Function(BuildContext ctx)? onCallback,
    bool canPop = true,
    bool autoClosed = true,
    String? buttonText,
  }) {
    DialogUtils.showMessageDialog(
      context,
      text: message,
      autoCloseOnPrimaryButtonClicked: autoClosed,
      primaryButtonText: buttonText ?? "OK",
      dialogType: DialogType.success,
      primaryButtonAction: (ctx) => onCallback!(ctx),
    );
  }

  void errorDialog(
    String message, {
    void Function()? onCallback,
    String? textButton,
  }) {
    DialogUtils.showMessageDialog(
      context,
      text: message,
      primaryButtonText: textButton,
      dialogType: DialogType.error,
      primaryButtonAction: (ctx) {
        if (onCallback != null) {
          onCallback();
        }
      },
    );
  }
}
