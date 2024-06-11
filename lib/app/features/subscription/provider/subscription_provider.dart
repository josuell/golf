import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:inside_golf_mobile/app/features/subscription/service/stripe_service.dart';

class SubscriptionProvider with ChangeNotifier {
  bool isLoading = false;
  final StripeService _stripeService = StripeService();
  Future<void> initPaymentSheet({
    required String currency,
    required int amount,
    required String description,
    required String email,
  }) async {
    try {
      isLoading = true;
      notifyListeners();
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
          // applePay: const PaymentSheetApplePay(
          //   merchantCountryCode: "FR",
          // ),
          // googlePay: const PaymentSheetGooglePay(
          //   merchantCountryCode: "FR",
          //   testEnv: true,
          // ),
          style: ThemeMode.dark,
        ),
      );
      isLoading = true;
      notifyListeners();
    } on StripeException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception();
    }
  }
}
