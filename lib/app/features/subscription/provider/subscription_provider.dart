import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:inside_golf_mobile/app/features/subscription/service/subscription_service.dart';
import 'package:inside_golf_mobile/app/models/profil/faq_model.dart';
import 'package:inside_golf_mobile/app/models/purchase/subscription_model.dart';

class SubscriptionProvider with ChangeNotifier {
  bool isLoading = false;
  bool hasError = false;
  SubscriptionModel subscriptionModel = SubscriptionModel();
  List<FaqModel>? faqModels ;
  final SubscriptionService _subscriptionService = SubscriptionService();

  void onLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  void resetErrorState() {
    hasError = false;
    notifyListeners();
  }

  Future<void> initPaymentSheet({
    String? customerID = "",
    required String currency,
    required double amount,
    required String priceId,
    required String description,
  }) async {
    try {
      onLoading(true);
      final data = await _subscriptionService.createPaymentIntent(
        currency: currency,
        amount: amount,
        priceId: priceId,
        customerId: customerID,
        description: description,
      );

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          customFlow: false,
          merchantDisplayName: description,
          paymentIntentClientSecret: data['client_secret'],
          customerEphemeralKeySecret: data['ephemeralKey'],
          customerId: data['customer'],
          style: ThemeMode.light,
          applePay: const PaymentSheetApplePay(
            buttonType: PlatformButtonType.pay,
            merchantCountryCode: 'FR',
          ),
          googlePay: const PaymentSheetGooglePay(
            buttonType: PlatformButtonType.pay,
            merchantCountryCode: 'FR',
            currencyCode: 'EUR',
            testEnv: false,
          ),
        ),
      );
    } catch (e) {
      throw Exception();
    }
  }
Future<void> faqList()async {
try{
  onLoading(true);
  faqModels = await _subscriptionService.getFaqList();
  onLoading(false);
}catch(e){
  rethrow;
}
}
  Future<void> activateProgram({
    required String programUuid,
    required String promoCode,
    required double reducedPrice,
    String? stripePriceId = "",
  }) async {
    try {
      await _subscriptionService.activateProgram(
        programUuid: programUuid,
        promoCode: promoCode,
        reducedPrice: reducedPrice,
        stripePriceId: stripePriceId,
      );
      onLoading(false);
    } catch (e) {
      throw Exception("Activate Error");
    }
  }

  Future<void> activateSubscription({
    required String offerUuid,
    required String promoCode,
    required double reducedPrice,
    String? stripePriceId = "",
  }) async {
    try {
      await _subscriptionService.activateSubscription(
        offerUuid: offerUuid,
        promoCode: promoCode,
        reducedPrice: reducedPrice,
        stripePriceId: stripePriceId,
      );
      onLoading(false);
    } catch (e) {
      throw Exception("Activate Error");
    }
  }

  Future<void> getSubscriptionDetails(BuildContext context) async {
    try {
      onLoading(true);
      subscriptionModel = await _subscriptionService.getSubscription();
      onLoading(false);
    } catch (e) {
      hasError = true;
      notifyListeners();
      throw Exception(e);
    } finally {
      onLoading(false);
    }
  }
}
