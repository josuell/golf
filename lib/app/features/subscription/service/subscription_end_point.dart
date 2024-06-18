import 'package:inside_golf_mobile/app/constants/constant_value.dart';

class SubscriptionEndPoint {
  static String stripeCustomers = "${ConstantValue.stripeBaseUrl}/customers";
  static String stripePaymentIntent =
      "${ConstantValue.stripeBaseUrl}/payment_intents";
}
