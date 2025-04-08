import 'dart:convert';

const Map<String, dynamic> defaultGooglePay = {
  "provider": "google_pay",
  "data": {
    "environment": "TEST",
    "apiVersion": 2,
    "apiVersionMinor": 0,
    "allowedPaymentMethods": [
      {
        "type": "CARD",
        "tokenizationSpecification": {
          "type": "PAYMENT_GATEWAY",
          "parameters": {
            "gateway": "stripe",
            "stripe:version": "2020-08-27",
            "stripe:publishableKey": "pk_test_51OASjoJv0OR4UrRPPxlc5aqNkkgQisxupxBTAZ8UemwL3J3aOHe7D1TIWTmuLwDbra3Ektzooz7a3exIghA3Y3hU000wMmjBS4",
          }
        },
        "parameters": {
          "allowedCardNetworks": ["VISA", "MASTERCARD"],
          "allowedAuthMethods": ["PAN_ONLY", "CRYPTOGRAM_3DS"],
          "billingAddressRequired": true,
          "billingAddressParameters": {"format": "FULL", "phoneNumberRequired": false}
        }
      }
    ],
    "merchantInfo": {
      "merchantId": "5569441848",
      "merchantName": "Inside Golf",
    },
    "transactionInfo": {"countryCode": "FR", "currencyCode": "EUR"}
  }
};

const Map<String, dynamic> defaultApplePay = {
  "provider": "apple_pay",
  "data": {
    "merchantIdentifier": "merchant.com.idevshop.oppgolf",
    "displayName": "Inside Golf",
    "merchantCapabilities": ["3DS", "debit", "credit"],
    "supportedNetworks": ["amex", "visa", "discover", "masterCard"],
    "countryCode": "FR",
    "currencyCode": "EUR",
    "requiredBillingContactFields": ["emailAddress", "name", "phoneNumber", "postalAddress"],
    "requiredShippingContactFields": [],
  }
};

String googlePayEncodedJson = jsonEncode(defaultGooglePay);
String applePayEncodedJson = jsonEncode(defaultApplePay);
