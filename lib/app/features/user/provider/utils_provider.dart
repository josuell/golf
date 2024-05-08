import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/service/utils/utils_service.dart';

class UtilsProvider with ChangeNotifier {
  final UtilsService _service = UtilsService();
  String link = "";
  bool isLoading = false;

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
}
