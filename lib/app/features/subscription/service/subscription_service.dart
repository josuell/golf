
import 'package:dio/dio.dart';
import 'package:inside_golf_mobile/app/features/subscription/service/subscription_end_point.dart';
import 'package:inside_golf_mobile/app/models/profil/faq_model.dart';
import 'package:inside_golf_mobile/app/models/purchase/subscription_model.dart';
import 'package:inside_golf_mobile/core/api/dio_client.dart';

class SubscriptionService {
  DioClient api = DioClient();

  Future<SubscriptionModel> getSubscription() async {
    try {
      Response response = await api.dio().then(
            (method) => method.get(
              SubscriptionEndPoint.subscriptionList,
            ),
          );
      SubscriptionModel subscriptionModel = SubscriptionModel.fromJson((response.data!["data"] as List).first);
      return subscriptionModel;
    } catch (e) {
      throw Exception();
    }
  }

  Future<List<FaqModel>> getFaqList()async{
    try {
      Response response = await api.dio().then(
            (method) => method.get(
          SubscriptionEndPoint.faqList,
        ),
      );
      List<FaqModel> faqs = [];
      if (response.statusCode == 200 && response.data != null) {

        final List<dynamic> memberList = response.data['hydra:member'];

        return memberList.map((item) => FaqModel.fromJson(item)).toList();
      }
      return faqs;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> createPaymentIntent({
    String? customerId,
    required double amount,
    required String currency,
    required String priceId,
    required String description,
  }) async {
    try {
      Map<String, dynamic> data = {
        "amount": (amount * 100).toInt(),
        "currency": currency,
        "price_id": priceId,
        "description": description,
      };
      if (customerId!.isNotEmpty) {
        data.addAll({
          "customer_id": customerId,
        });
      }
      Response response = await api.dio().then(
            (method) => method.post(
              SubscriptionEndPoint.stripePaymentIntent,
              data: data,
            ),
          );
      return response.data!["data"];
    } catch (e) {
      throw Exception();
    }
  }

  Future<Map<String, dynamic>> activateSubscription({
    required String offerUuid,
    required String promoCode,
    required double reducedPrice,
    String? stripePriceId = "",
  }) async {
    try {
      Map<String, dynamic> data = {
        "offer_uuid": offerUuid,
        "subscribed": true,
        "promoCodeUsed": promoCode,
        "reducedPrice": reducedPrice,
      };

      if (stripePriceId!.isNotEmpty) {
        data.addAll({
          "stripePriceId": stripePriceId,
        });
      }

      Response response = await api.dio().then(
            (method) => method.post(
              SubscriptionEndPoint.subscriptionPurchased,
              data: data,
            ),
          );
      return response.data;
    } catch (e) {
      throw Exception("Notify Error");
    }
  }

  Future<Map<String, dynamic>> activateProgram({
    required String programUuid,
    required String promoCode,
    required double reducedPrice,
    String? stripePriceId = "",
  }) async {
    Map<String, dynamic> data = {
      "sub_program_uuid": programUuid,
      "subscribed": true,
      "promoCodeUsed": promoCode,
      "reducedPrice": reducedPrice,
    };
    if (stripePriceId!.isNotEmpty) {
      data.addAll({
        "stripePriceId": stripePriceId,
      });
    }
    try {
      Response response = await api.dio().then(
            (method) => method.post(
              SubscriptionEndPoint.programPurchased,
              data: data,
            ),
          );
      return response.data;
    } catch (e) {
      throw Exception("Notify Error");
    }
  }
}
