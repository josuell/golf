import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/subscription/service/subscription_end_point.dart';

class StripeService {
  Dio dio = Dio();
  Future<Map<String, dynamic>> createCustomer(String name, String email) async {
    try {
      Response response = await dio.post(
        SubscriptionEndPoint.stripeCustomers,
        options: Options(
          headers: {"Authorization": "Bearer ${ConstantValue.stripeSecretKey}"},
        ),
        data: {
          "name": name,
          "email": email,
        },
      );
      return response.data!;
    } catch (e) {
      throw Exception();
    }
  }

  Future<Map<String, dynamic>> createPaymentIntent({
    required String currency,
    required int amount,
    required String description,
    required String email,
  }) async {
    try {
      Response response = await dio.post(
        SubscriptionEndPoint.stripePaymentIntent,
        options: Options(
          headers: {
            "Authorization": "Bearer ${ConstantValue.stripeSecretKey}",
            "Content-Type": "application/x-www-form-urlencoded",
          },
        ),
        data: {
          "currency": currency,
          "amount": amount.toString(),
          "automatic_payment_methods[enabled]": true,
          "description": description,
          "receipt_email": email,
          // "customer": email,
        },
      );
      return response.data!;
    } catch (e) {
      throw Exception(e);
    }
  }
}
