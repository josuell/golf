import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/subscription/provider/subscription_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/purchase/offer_model.dart';
import 'package:inside_golf_mobile/app/models/purchase/price_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_details_model.dart';
import 'package:inside_golf_mobile/app/screen/purchase/widgets/purchase_program_card.dart';
import 'package:inside_golf_mobile/app/screen/training/program/complete_program_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class PurchaseProgramScreen extends StatefulWidget {
  final OfferModel offerModel;
  final SubProgramDetailsModel? subProgramDetails;
  final String? title;
  final bool? isOffer;
  final String? imageUrl;
  final BetterPlayerController? previousController;
  const PurchaseProgramScreen({
    super.key,
    required this.offerModel,
    this.isOffer = true,
    this.imageUrl,
    this.subProgramDetails,
    this.title,
    this.previousController,
  });

  @override
  State<PurchaseProgramScreen> createState() => _PurchaseProgramScreenState();
}

class _PurchaseProgramScreenState<T> extends State<PurchaseProgramScreen> {
  bool isPromo = false;
  bool isPromoCodeValidate = false;
  TextEditingController promoCode = TextEditingController();
  PriceModel? _selectedValue;
  String code = "";

  final _formKey = GlobalKey<FormState>();

  bool wrongPromoCode = true;
  BetterPlayerController? _previousController;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.offerModel.prices!.isNotEmpty
        ? widget.offerModel.prices![0]
        : PriceModel(
            price: 50,
            interval: 3,
            promoReductionRate: 10,
          );
    _previousController = widget.previousController;
    if (_previousController != null) {
      _previousController!.addEventsListener(_previousControllerListener);
    }
  }

  void _previousControllerListener(BetterPlayerEvent event) {
    if (event.betterPlayerEventType == BetterPlayerEventType.play) {
      _previousController!.pause();
    }
  }

  @override
  void dispose() {
    if (_previousController != null) {
      _previousController!.removeEventsListener(_previousControllerListener);
    }
    super.dispose();
  }

  double currencyWithPromo(PriceModel price) {
    return ((price.promoReductionRate ?? 1) * price.price) / 100;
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
                            PurchaseProgramCard(
                              title: widget.isOffer!
                                  ? "${word.subscription} ${widget.offerModel.title}"
                                  : "${word.formation} ${widget.offerModel.title}",
                              priceList: widget.offerModel.prices ??
                                  [
                                    PriceModel(
                                      price: 0,
                                      interval: 0,
                                      promoReductionRate: 0,
                                    ),
                                  ],
                              isOffer: widget.isOffer,
                              isPromo: isPromoCodeValidate,
                              imageUrl: widget.imageUrl,
                              onCallback: (price) {
                                setState(() {
                                  _selectedValue = price;
                                });
                              },
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Visibility(
                              visible: _selectedValue!.promoCode!.isNotEmpty,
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
                                        if (validator!.toLowerCase() != _selectedValue!.promoCode!.toLowerCase()) {
                                          return {
                                            InputFormType.error: word.wrongPromoCode,
                                          };
                                        }
                                        return {InputFormType.normal: ""};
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
                                                int ellapsedTime = _selectedValue!.promoExpireAt!.dateTime!.difference(DateTime.now()).inSeconds;
                                                if (_formKey.currentState!.validate()) {
                                                  if (((_selectedValue!.promoCodeMaxUsage != null) && ellapsedTime <= 0) ||
                                                      ((_selectedValue!.promoCodeMaxUsage != null) &&
                                                          (_selectedValue!.timesRedeemed! >= _selectedValue!.promoCodeMaxUsage!))) {
                                                    errorDialog(word.invalidPromoCode);
                                                  } else if ((_selectedValue!.promoCodeMaxUsage == null) && (ellapsedTime <= 0)) {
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
                              visible: isPromo && (_selectedValue!.promoReductionRate! == 100),
                              child: Column(
                                children: [
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  Text(
                                    word.activateThisProgram,
                                    style: textTheme.titleMedium,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  CustomTextButton(
                                    text: word.activate,
                                    backgroundColor: ColorsPallete.blue80,
                                    onPressed: () async {
                                      await activateProgram(
                                        word,
                                        subscriptionProvider,
                                        Provider.of<ProgramProvider>(
                                          context,
                                          listen: false,
                                        ),
                                        isActivation: true,
                                        stripePriceId: _selectedValue!.stripePriceId,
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
                              visible: (isPromo && (_selectedValue!.promoReductionRate! < 100)) || !isPromo,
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
                                        Provider.of<ProgramProvider>(
                                          context,
                                          listen: false,
                                        ),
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
                                        Provider.of<ProgramProvider>(
                                          context,
                                          listen: false,
                                        ),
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
                                        Provider.of<ProgramProvider>(
                                          context,
                                          listen: false,
                                        ),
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

  double finalPrice() {
    double priceF = isPromo ? (_selectedValue!.price - currencyWithPromo(_selectedValue!)) : _selectedValue!.price;
    return priceF;
  }

  Future<void> activateProgram(
    AppLocalizations word,
    SubscriptionProvider subscriptionProvider,
    ProgramProvider programProvider, {
    bool? isActivation = false,
    String? stripePriceId = "",
  }) async {
    try {
      await subscriptionProvider.activateProgram(
        programUuid: widget.subProgramDetails!.uuid!,
        promoCode: _selectedValue!.promoCode ?? "",
        reducedPrice: finalPrice(),
        stripePriceId: stripePriceId,
      );
      successDialog(
        isActivation! ? word.programActivationSuccess : word.paymentSucces,
        onCallback: (ctx) async {
          await programProvider.getSubProgramDetails(
            widget.subProgramDetails!.uuid!,
          );
          subscriptionProvider.onLoading(false);
          Provider.of<ProgramProvider>(context, listen: false).subProgramDetails!.enabled();
          navigateTo(
            CompleteProgram(
              subProgramTitle: widget.title!.isNotEmpty ? widget.title! : widget.offerModel.title,
              subProgramDetails: Provider.of<ProgramProvider>(context, listen: false).subProgramDetails!,
              isFromPayment: true,
            ),
          );
        },
      );
    } catch (e) {
      if (e.toString().contains("Activate Error")) {
        refetch(
          word,
          subscriptionProvider,
          programProvider,
          isActivation: isActivation,
          stripePriceId: stripePriceId,
        );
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
    ProgramProvider programProvider,
  ) async {
    try {
      await subscriptionProvider.initPaymentSheet(
        currency: "eur",
        amount: finalPrice(),
        description: widget.offerModel.title,
        priceId: _selectedValue!.stripePriceId!,
        customerID: widget.offerModel.customerID,
      );
      await Stripe.instance.presentPaymentSheet();
      await activateProgram(word, subscriptionProvider, programProvider);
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
        refetch(word, subscriptionProvider, programProvider);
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
    SubscriptionProvider subscriptionProvider,
    ProgramProvider programProvider, {
    bool? isActivation = false,
    String? stripePriceId = "",
  }) async {
    Future.delayed(const Duration(seconds: 2), () {
      errorDialog(
        word.errorOnActivateProgram,
        textButton: word.reload,
        onCallback: () async {
          await subscriptionProvider
              .activateProgram(
            programUuid: widget.subProgramDetails!.uuid!,
            promoCode: _selectedValue!.promoCode ?? "",
            reducedPrice: finalPrice(),
            stripePriceId: stripePriceId,
          )
              .then((value) {
            Future.delayed(const Duration(milliseconds: 700), () {
              successDialog(
                isActivation! ? word.programActivationSuccess : word.paymentSucces,
                onCallback: (ctx) async {
                  await programProvider.getSubProgramDetails(widget.subProgramDetails!.uuid!);
                  subscriptionProvider.onLoading(false);
                  Provider.of<ProgramProvider>(context, listen: false).subProgramDetails!.enabled();
                  navigateTo(
                    CompleteProgram(
                      subProgramTitle: widget.title!.isNotEmpty ? widget.title! : widget.offerModel.title,
                      subProgramDetails: Provider.of<ProgramProvider>(context, listen: false).subProgramDetails!,
                      isFromPayment: true,
                    ),
                  );
                },
              );
            });
          }).onError((error, stackTrace) {
            refetch(word, subscriptionProvider, programProvider, isActivation: isActivation);
          });
        },
      );
    });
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
