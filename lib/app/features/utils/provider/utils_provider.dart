import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/utils/service/utils_service.dart';
import 'package:inside_golf_mobile/app/models/utils/home_page_parameter.dart';

class UtilsProvider with ChangeNotifier {
  final UtilsService _service = UtilsService();
  String link = "";
  bool isLoading = false;
  bool isConnectedToInternet = true;
  HomePageParameter onBoardingParameter =
      HomePageParameter(description: [], imageUrl: "", videoUrl: "");

  UtilsProvider() {
    StreamSubscription<ConnectivityResult> subscription =
        Connectivity().onConnectivityChanged.listen((event) {
      // isConnectedToInternet = event.
    });
  }

  onLoading(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  Future<String> shareLink() async {
    try {
      if (link.isEmpty) {
        onLoading(true);
        link = await _service.shareLink();
      }
      return link;
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> onBoarding() async {
    try {
      onLoading(true);
      onBoardingParameter = await _service.getParameters();
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }
}
