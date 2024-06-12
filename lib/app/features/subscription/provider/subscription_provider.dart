import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:inside_golf_mobile/app/features/subscription/service/stripe_service.dart';

class SubscriptionProvider with ChangeNotifier {
  bool isLoading = false;
  final StripeService _stripeService = StripeService();

  void onLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  Future<void> initPaymentSheet({
    required String currency,
    required double amount,
    required String description,
    required String email,
  }) async {
    try {
      onLoading(true);
      final data = await _stripeService.createPaymentIntent(
        currency: currency,
        amount: amount,
        description: description,
        email: email,
      );

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          customFlow: false,
          merchantDisplayName: 'Test Payment',
          paymentIntentClientSecret: data['client_secret'],
          customerEphemeralKeySecret: data['ephemeralKey'],
          customerId: data['id'],
          billingDetails: BillingDetails(email: email, name: "Fmap"),
          // applePay: const PaymentSheetApplePay(
          //   merchantCountryCode: "FR",
          // ),
          // googlePay: const PaymentSheetGooglePay(
          //   merchantCountryCode: "FR",
          //   testEnv: true,
          // ),
          style: ThemeMode.light,
        ),
      );
    } catch (e) {
      throw Exception();
    }
  }
}
